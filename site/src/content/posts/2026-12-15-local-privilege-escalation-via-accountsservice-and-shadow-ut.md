---
title: "Local privilege escalation via AccountsService and shadow-utils"
description: "Alejandro Colomar has announced a local-privilege escalation (LPE) vulnerability in shadow-utils when used with the AccountsService D-Bus service. I've released publicly shadow-utils versions: 4.20.5, 4.19.5, 4.18.1, 4.1"
pubDate: 2026-12-15T14:56:23+00:00
addedAt: 2026-12-15T20:25:24.314964+00:00
source: "LWN.net"
category: devops_linux
sourceUrl: "https://lwn.net/Articles/1114185/"
tags: ["privilege-escalation", "vulnerab"]
heat: 91
score: 1.48696
readMinutes: 1
hnPoints: 1
hnComments: 0
buzz: 11
---

Alejandro Colomar has announced a local-privilege escalation (LPE) vulnerability in shadow-utils when used with the AccountsService D-Bus service. I've released publicly shadow-utils versions: 4.20.5, 4.19.5, 4.18.1, 4.17.5, 4.16.1, 4.15.4, 4.14.9, and 4.13.1. Upgrade immediately if you're using AccountsService (quite likely, these days), and consider upgrading soon if you're not. The bug that enables this LPE is decades old, so you can assume your version of shadow-utils is vulnerable.

*Reproduced from the LWN.net feed. No model was used to write this entry — follow the link for the full article.*
