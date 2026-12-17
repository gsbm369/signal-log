---
title: "macOS 27 runs on Raspberry Pi 5 (bare metal XNU)"
description: "Over the weekend, I noticed a few new 'macOS on Raspberry Pi' projects in my feeds, most notably MacOS-on-Raspberry-Pi and ProjectMalum . I've seen plenty of emulator-based approaches to running one OS on a device it doe"
pubDate: 2026-12-16T03:50:00+00:00
addedAt: 2026-12-17T20:45:49.004118+00:00
source: "Jeff Geerling"
category: deep_dives
sourceUrl: "https://www.jeffgeerling.com/blog/2026/macos-27-on-raspberry-pi-5/"
tags: ["gpu"]
heat: 61
score: 0.82563
readMinutes: 1
image: "https://www.jeffgeerling.com/blog/2026/macos-27-on-raspberry-pi-5/pi-5-macos-malum.jpg"
imageAlt: "Pi 5 ProjectMalum running macOS 27.2"
hnPoints: 13
hnComments: 2
buzz: 42
---

Over the weekend, I noticed a few new 'macOS on Raspberry Pi' projects in my feeds, most notably MacOS-on-Raspberry-Pi and ProjectMalum . I've seen plenty of emulator-based approaches to running one OS on a device it doesn't support, so even though it is technically interesting, I didn't pursue testing the former project, as it is based on iDroid and runs macOS within a stripped-down HLE (High-Level Emulation) layer. Instead, I spent a couple days tinkering with ProjectMalum, and at the end, had a functional, though very sluggish macOS 27.2 install booting natively on the Pi, with Metal GPU acceleration through the Pi's VideoCore VII iGPU.

*Reproduced from the Jeff Geerling feed. No model was used to write this entry — follow the link for the full article.*
