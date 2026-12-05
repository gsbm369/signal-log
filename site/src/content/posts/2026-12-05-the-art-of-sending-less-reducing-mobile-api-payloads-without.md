---
title: "The art of sending less: reducing mobile API payloads without breaking clients"
description: "Introduction We handle a lot of traffic, so we keep looking for ways to make our systems more efficient. One question led us to look closer at our application programming interface (API) responses: how much data were we "
pubDate: 2026-12-05T00:00:00+00:00
addedAt: 2026-12-05T11:53:28.761711+00:00
source: "Grab Engineering"
category: company_eng
sourceUrl: "https://engineering.grab.com/art-of-sending-less"
tags: ["tech"]
heat: 74
score: 0.82941
readMinutes: 1
image: "https://engineering.grab.com/img/art-of-less/figure-1.png"
imageAlt: "Bar chart of request share versus estimated savings share by legacy response size bucket"
hnPoints: 0
hnComments: 0
buzz: 0
---

Introduction We handle a lot of traffic, so we keep looking for ways to make our systems more efficient. One question led us to look closer at our application programming interface (API) responses: how much data were we sending more than once? In some merchant-menu responses, multiple items shared the same size choices and add-ons, but we repeated those options under each item. Gzip reduced the bytes sent over the network, yet Android and iOS clients still had to parse each copy after decompression. Could we send those shared options once while preserving the response model our mobile business logic depends on? What would that change do to the traffic we handle? Problem statement To see where payload reduction could have the greatest impact, we examined production traffic. Response sizes followed a long-tailed distribution: most requests were small, while a much smaller group of large re

*Reproduced from the Grab Engineering feed. No model was used to write this entry — follow the link for the full article.*
