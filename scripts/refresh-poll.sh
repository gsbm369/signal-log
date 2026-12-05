#!/usr/bin/env bash
# The homelab half of the refresh button (.github/workflows/refresh.yml).
#
# Runs every 5 minutes from signal-log-refresh-poll.timer. Asks GitHub, OUTBOUND,
# where the `refresh-request` branch points; if it moved since the last request
# this script acted on, starts signal-log-cycle.service. Nothing listens; the
# home network stays closed. `git ls-remote` on this public repo needs no
# credentials and is not subject to the REST API's 60/hour anonymous limit,
# which wait-for-deploy.sh already spends.
#
# A request is HELD, not dropped (the seen-marker is not advanced), when:
#   - a cycle is running             -> it would only queue behind it
#   - the last cycle ended < 15 min  -> one refresh per 15 minutes
#   - GitHub cannot be reached       -> retried at the next poll
# Several presses between two polls are one request: only the branch's current
# position is read.
#
# First run (no marker): records where the branch is and does not act, so
# installing this never fires a cycle by itself. If the branch does not exist
# yet, the marker is "none" and the first ever press acts.
#
# Exit 0 in every expected case (including "held"); 1 only if the cycle could
# not be started. Logs only when something happens, to logs/refresh-poll.log.
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT" || exit 1

STATE="${REFRESH_STATE:-$HOME/.local/state/signal-log/refresh-request.seen}"
COOLDOWN_S="${REFRESH_COOLDOWN_S:-900}"
SYSTEMCTL="${SYSTEMCTL:-systemctl}"
UNIT="signal-log-cycle.service"
REF="refs/heads/refresh-request"

log() { printf '[%s] %s\n' "$(date -u '+%Y-%m-%d %H:%M:%S UTC')" "$*"; }

mkdir -p "$(dirname "$STATE")"

out="$(GIT_TERMINAL_PROMPT=0 timeout 30 git ls-remote origin "$REF" 2>/dev/null)"
if [ $? -ne 0 ]; then
  log "WARN: could not reach GitHub; any pending request waits for the next poll"
  exit 0
fi
remote="$(printf '%s\n' "$out" | awk 'NR==1{print $1}')"
remote="${remote:-none}"

if [ ! -s "$STATE" ]; then
  printf '%s\n' "$remote" > "$STATE"
  log "first run: recorded refresh-request at ${remote:0:7}; not acting on it"
  exit 0
fi
seen="$(head -1 "$STATE")"
[ "$remote" = "$seen" ] && exit 0
[ "$remote" = "none" ] && exit 0   # branch deleted: nothing to request

state="$("$SYSTEMCTL" --user show "$UNIT" -p ActiveState --value 2>/dev/null)"
if [ "$state" = "activating" ] || [ "$state" = "active" ] || [ "$state" = "deactivating" ]; then
  log "request ${remote:0:7} held: a cycle is running"
  exit 0
fi

# Monotonic (usec since boot), not wall clock: systemd 249 on this host has no
# --timestamp=unix ("Invalid value: unix."), and the wall-clock form ends in a
# zone abbreviation (IST) that `date -d` cannot read reliably. 0 = no cycle has
# ended since boot, so nothing to cool down from.
mono="$("$SYSTEMCTL" --user show "$UNIT" -p ExecMainExitTimestampMonotonic --value 2>/dev/null)"
case "$mono" in ''|*[!0-9]*) mono=0 ;; esac
up="$(cut -d. -f1 /proc/uptime)"
age=$(( mono > 0 ? up - mono / 1000000 : COOLDOWN_S ))
if [ "$age" -lt "$COOLDOWN_S" ]; then
  log "request ${remote:0:7} held: last cycle ended ${age}s ago (< ${COOLDOWN_S}s)"
  exit 0
fi

if ! "$SYSTEMCTL" --user start --no-block "$UNIT"; then
  log "FATAL: request ${remote:0:7}: could not start $UNIT"
  exit 1
fi
printf '%s\n' "$remote" > "$STATE"
log "request ${remote:0:7}: started $UNIT"
exit 0
