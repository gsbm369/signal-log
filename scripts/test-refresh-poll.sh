#!/usr/bin/env bash
# refresh-poll.sh against a fake `git ls-remote` and a fake `systemctl`.
# No network, no real cycle. Each case is a way the refresh button could
# misfire: fire on install, fire twice for one press, start a second cycle on
# top of a running one, ignore the cooldown, or lose a press it had to hold.
set -uo pipefail

POLL="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/refresh-poll.sh"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
FAILS=0
ok()   { printf '  PASS  %s\n' "$1"; }
bad()  { printf '  FAIL  %s\n' "$1"; FAILS=$((FAILS+1)); }
want() { [ "$2" = "$3" ] && ok "$1" || bad "$1 (got '$2', want '$3')"; }

mkdir -p "$T/bin"
cat > "$T/bin/git" <<'EOF'
#!/usr/bin/env bash
case "$1" in
  fetch) exit 0 ;;
  log)   cat "$FAKE/pressed"; exit 0 ;;
esac
r="$(cat "$FAKE/remote")"
[ "$r" = FAIL ] && exit 128
[ -n "$r" ] && printf '%s\trefs/heads/refresh-request\n' "$r"
exit 0
EOF
cat > "$T/bin/systemctl" <<'EOF'
#!/usr/bin/env bash
# Behaves like systemd 249 on this host: no --timestamp= option (it answers
# "Invalid value: unix." and exits 1), timestamps as usec since boot.
case "$*" in *--timestamp=*) echo "Invalid value: unix." >&2; exit 1 ;; esac
case "$*" in
  *"-p ActiveState"*)           cat "$FAKE/active" ;;
  *"-p Result"*)                cat "$FAKE/result" ;;
  *"-p ExecMainStartTimestampMonotonic"*)
      l="$(cat "$FAKE/started")"; [ "$l" = 0 ] && { echo 0; exit 0; }
      up="$(cut -d. -f1 /proc/uptime)"; echo $(( (up - ($(date +%s) - l)) * 1000000 )) ;;
  *"-p ExecMainExitTimestampMonotonic"*)
      l="$(cat "$FAKE/last")"; [ "$l" = 0 ] && { echo 0; exit 0; }
      up="$(cut -d. -f1 /proc/uptime)"; echo $(( (up - ($(date +%s) - l)) * 1000000 )) ;;
  *start*)                      echo "$*" >> "$FAKE/starts"; [ -e "$FAKE/startfail" ] && exit 1; exit 0 ;;
esac
EOF
chmod +x "$T/bin/"*

export FAKE="$T" PATH="$T/bin:$PATH" SYSTEMCTL="$T/bin/systemctl"
export REFRESH_STATE="$T/seen" REFRESH_COOLDOWN_S=900
reset() { rm -f "$T/seen" "$T/starts" "$T/startfail"; echo inactive > "$T/active"; echo 0 > "$T/last"
          echo 0 > "$T/started"; echo success > "$T/result"; date +%s > "$T/pressed"; }
remote() { printf '%s' "$1" > "$T/remote"; }
poll()   { "$POLL" >> "$T/log" 2>&1; echo $?; }
starts() { [ -e "$T/starts" ] && wc -l < "$T/starts" | tr -d ' ' || echo 0; }
A=aaaaaaa1111111111111111111111111111111111; B=bbbbbbb2222222222222222222222222222222222

echo "-- install --"
reset; remote "$A"
want "first run exits 0" "$(poll)" 0
want "first run does not start a cycle (installing never fires one)" "$(starts)" 0
want "  ... and records where the branch is" "$(cat "$T/seen")" "$A"
want "an unchanged branch starts nothing" "$(poll; starts)" "$(printf '0\n0')"

reset; remote ""
poll >/dev/null
want "no branch yet: marker is 'none'" "$(cat "$T/seen")" none
remote "$A"; poll >/dev/null
want "  ... so the first ever press acts" "$(starts)" 1

echo "-- a press --"
reset; remote "$A"; poll >/dev/null; remote "$B"
want "a moved branch starts one cycle" "$(poll; starts)" "$(printf '0\n1')"
grep -q -- "--user start --no-block signal-log-cycle.service" "$T/starts" \
  && ok "  ... the cycle unit, non-blocking" || bad "  ... the cycle unit, non-blocking"
want "  ... and the next poll does not start it again" "$(poll >/dev/null; starts)" 1

echo "-- what it must hold, not drop --"
reset; remote "$A"; poll >/dev/null; remote "$B"; echo activating > "$T/active"
want "a running cycle holds the request" "$(poll >/dev/null; starts)" 0
want "  ... without marking it seen" "$(cat "$T/seen")" "$A"
echo inactive > "$T/active"
want "  ... and it runs once the cycle is done" "$(poll >/dev/null; starts)" 1

reset; remote "$A"; poll >/dev/null; remote "$B"; date +%s > "$T/last"
want "a cycle that ended just now holds the request (15-min cooldown)" "$(poll >/dev/null; starts)" 0
echo $(( $(date +%s) - 901 )) > "$T/last"
want "  ... released after 15 minutes" "$(poll >/dev/null; starts)" 1

reset; remote "$A"; poll >/dev/null; remote FAIL
want "GitHub unreachable: exit 0, nothing started" "$(poll; starts)" "$(printf '0\n0')"
want "  ... marker untouched" "$(cat "$T/seen")" "$A"
remote "$B"
want "  ... the press is picked up at the next poll" "$(poll >/dev/null; starts)" 1

reset; remote "$A"; poll >/dev/null; remote "$B"; touch "$T/startfail"
want "a start that fails exits 1" "$(poll)" 1
want "  ... and keeps the request pending" "$(cat "$T/seen")" "$A"

echo "-- a press already served --"
now=$(date +%s)
reset; remote "$A"; poll >/dev/null; remote "$B"
echo $((now-180)) > "$T/pressed"; echo $((now-120)) > "$T/started"; echo $((now-1000)) > "$T/last"
want "a cycle that STARTED after the press and succeeded serves it: no second cycle" "$(poll >/dev/null; starts)" 0
want "  ... the request is marked done" "$(cat "$T/seen")" "$B"
grep -q "served by the cycle" "$T/log" && ok "  ... and the log says which cycle served it" || bad "  ... and the log says which cycle served it"

reset; remote "$A"; poll >/dev/null; remote "$B"
echo $((now-180)) > "$T/pressed"; echo $((now-120)) > "$T/started"; echo $((now-1000)) > "$T/last"; echo exit-code > "$T/result"
want "a cycle after the press that FAILED does not serve it: a new cycle runs" "$(poll >/dev/null; starts)" 1

reset; remote "$A"; poll >/dev/null; remote "$B"
echo $((now-60)) > "$T/pressed"; echo $((now-1200)) > "$T/started"; echo $((now-1000)) > "$T/last"
want "a cycle that started 19 min BEFORE the press does not serve it" "$(poll >/dev/null; starts)" 1

# 2026-12-11 exactly: cycle started 08:53:42, pressed 08:54:04 (22 s later),
# live 08:56. The cycle fetched feeds after the press; it served it.
reset; remote "$A"; poll >/dev/null; remote "$B"
echo $((now-150)) > "$T/started"; echo $((now-128)) > "$T/pressed"; echo $((now-1000)) > "$T/last"
want "2026-12-11: a cycle that started 22 s before the press serves it" "$(poll >/dev/null; starts)" 0

echo
[ "$FAILS" -eq 0 ] && { echo "All refresh-poll tests passed."; exit 0; }
echo "FAILED: $FAILS"; exit 1
