---
title: "Windfall: AMD and Nvidia GPU Driver for Apple Silicon"
description: "As part of my macOS on the 128-core Thelio Astra adventure, I worked on a macOS GPU driver for AMD graphics cards on arm64 systems (Pi 5 and Ampere Altra CPUs), starting with old Polaris-era cards. I wanted better graphi"
pubDate: 2026-12-31T08:40:00+00:00
addedAt: 2027-01-01T12:53:12.095523+00:00
source: "Jeff Geerling"
category: deep_dives
sourceUrl: "https://www.jeffgeerling.com/blog/2026/windfall-gpu-driver-for-macos/"
tags: ["gpu", "nvidia", "amd"]
heat: 100
score: 2.00495
readMinutes: 1
image: "https://www.jeffgeerling.com/blog/2026/windfall-gpu-driver-for-macos/amd-rx-6700-xt-macbook-air.jpg"
imageAlt: "AMD RX 6700 XT on M4 MacBook Air"
hnPoints: 8
hnComments: 0
buzz: 35
---

As part of my macOS on the 128-core Thelio Astra adventure, I worked on a macOS GPU driver for AMD graphics cards on arm64 systems (Pi 5 and Ampere Altra CPUs), starting with old Polaris-era cards. I wanted better graphics support for non-Apple Silicon arm64 macOS 27, and I got it. It was better than running Mesa's llvmpipe on macOS across 64 or 128 CPU cores, as well as the Pi 5's VideoCore VII GPU.

*Reproduced from the Jeff Geerling feed. No model was used to write this entry — follow the link for the full article.*
