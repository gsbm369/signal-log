---
title: "A Gentle Introduction to Xenomai (Sigma Star)"
description: "The Sigma Star blog is carrying an article by Richard Weinberger about the Xenomai realtime system. Xenomai doesn't try to make Linux a realtime kernel."
pubDate: 2026-12-16T15:07:32+00:00
addedAt: 2026-12-18T06:38:41.568416+00:00
source: "LWN.net"
category: devops_linux
sourceUrl: "https://lwn.net/Articles/1114418/"
tags: ["linux", "kernel"]
heat: 62
score: 0.74681
readMinutes: 1
hnPoints: 0
hnComments: 0
buzz: 0
---

The Sigma Star blog is carrying an article by Richard Weinberger about the Xenomai realtime system. Xenomai doesn't try to make Linux a realtime kernel. It tames Linux instead. From an application's point of view, it still feels like programming for Linux. Xenomai places its own realtime kernel, called Cobalt, inside the Linux kernel and lets it run side by side with Linux. Both kernels share the same hardware, so somebody has to decide who gets to handle an interrupt first. That's the job of the interrupt pipeline. It's what makes realtime happen on a Xenomai system.

*Reproduced from the LWN.net feed. No model was used to write this entry — follow the link for the full article.*
