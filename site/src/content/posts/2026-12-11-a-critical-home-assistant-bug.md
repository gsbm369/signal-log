---
title: "A critical Home Assistant bug"
description: "Home Assistant 2026.12.2 has been released with a fix for a bug in the orjson module that could allow a remote attacker to bypass authentication and access a system. Remote access through Nabu Casa has been disabled for "
pubDate: 2026-12-11T14:45:49+00:00
addedAt: 2026-12-13T18:33:16.042933+00:00
source: "LWN.net"
category: devops_linux
sourceUrl: "https://lwn.net/Articles/1113166/"
tags: ["tech"]
heat: 58
score: 0.57703
readMinutes: 1
hnPoints: 0
hnComments: 0
buzz: 0
---

Home Assistant 2026.12.2 has been released with a fix for a bug in the orjson module that could allow a remote attacker to bypass authentication and access a system. Remote access through Nabu Casa has been disabled for all unpatched systems, but can be re-enabled temporarily if needed. Note that an update does not appear to be available for sites that were installed with the deprecated "core" or "supervised" methods.

*Reproduced from the LWN.net feed. No model was used to write this entry — follow the link for the full article.*
