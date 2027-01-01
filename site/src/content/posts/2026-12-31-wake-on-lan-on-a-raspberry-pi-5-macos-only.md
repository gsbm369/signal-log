---
title: "Wake-on-LAN on a Raspberry Pi 5 (macOS only)"
description: "Pectin and Project Malum (which let you run macOS on a Pi 5) both added Sleep and Wake-on-LAN support. Wake-on-LAN (WoL) allows computers to be woken from sleep (or in some cases, booted from poweroff) when a 'magic pack"
pubDate: 2026-12-31T15:30:00+00:00
addedAt: 2027-01-01T12:53:12.095679+00:00
source: "Jeff Geerling"
category: deep_dives
sourceUrl: "https://www.jeffgeerling.com/blog/2026/wake-on-lan-on-a-raspberry-pi-5-macos-only/"
tags: ["tech"]
heat: 57
score: 0.77822
readMinutes: 1
image: "https://www.jeffgeerling.com/blog/2026/wake-on-lan-on-a-raspberry-pi-5-macos-only/macos-sleep-menu-item.jpeg"
imageAlt: "macOS Sleep menu item selected on Pi 5 running Pectin"
hnPoints: 1
hnComments: 1
buzz: 11
---

Pectin and Project Malum (which let you run macOS on a Pi 5) both added Sleep and Wake-on-LAN support. Wake-on-LAN (WoL) allows computers to be woken from sleep (or in some cases, booted from poweroff) when a 'magic packet' is sent to the computer's Ethernet port. The Raspberry Pi 5's RP1 chip can be powered even when the main SoC is powered down, and is where the Ethernet 'GEM' is located, which responds to these packets.

*Reproduced from the Jeff Geerling feed. No model was used to write this entry — follow the link for the full article.*
