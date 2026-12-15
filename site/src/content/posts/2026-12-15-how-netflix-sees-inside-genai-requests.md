---
title: "How Netflix Sees Inside GenAI Requests"
description: "By Dharamendra Kumar , Luis Pollo and David Leen . Introduction At Netflix, understanding a GenAI interaction requires more than its latency or status code."
pubDate: 2026-12-15T18:05:43+00:00
addedAt: 2026-12-15T20:25:24.314676+00:00
source: "Netflix Tech"
category: company_eng
sourceUrl: "https://netflixtechblog.com/how-netflix-sees-inside-genai-requests-09a835d6335a?source=rss----2615bd06b42e---4"
tags: ["tech"]
heat: 67
score: 0.8957
readMinutes: 1
image: "https://cdn-images-1.medium.com/max/1024/1*hHcY9pOYDNEkuLuu11gwRw.png"
hnPoints: 0
hnComments: 0
buzz: 0
---

By Dharamendra Kumar , Luis Pollo and David Leen . Introduction At Netflix, understanding a GenAI interaction requires more than its latency or status code. Engineers need to inspect what an application sent to a model or tool and what came back. Our centralized gateways provide a common place to observe those exchanges, but turning them into analytical records introduces work that competes with serving requests. Figure 1. Centralized GenAI gateways connect Netflix applications and AI agents to models and tools, while interaction data flows to capture and offline analysis. The capture pipeline has to handle large multimodal bodies, long-lived streaming responses, and different provider formats. Its governing constraint is serving availability: if capture is slow, unavailable, or over its resource budget, the model request still needs to complete. This post explains how we capture data fr

*Reproduced from the Netflix Tech feed. No model was used to write this entry — follow the link for the full article.*
