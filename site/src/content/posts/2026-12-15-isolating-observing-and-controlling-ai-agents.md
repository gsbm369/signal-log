---
title: "Isolating, observing and controlling AI agents"
description: "How Netflix sandboxed agents without slowing developers down Alex Burnos , Ian Haken , Josh Leder , Justice Cassel , Scott Behrens At Netflix we embrace AI agents for tasks ranging from internal productivity to member-fa"
pubDate: 2026-12-15T18:05:53+00:00
addedAt: 2026-12-15T20:25:24.314601+00:00
source: "Netflix Tech"
category: company_eng
sourceUrl: "https://netflixtechblog.com/isolating-observing-and-controlling-ai-agents-c8f6e4c505e7?source=rss----2615bd06b42e---4"
tags: ["tech"]
heat: 67
score: 0.8957
readMinutes: 1
image: "https://cdn-images-1.medium.com/max/1024/1*Ch6SRq7YTRXlLZ0Jt3sVuw.png"
hnPoints: 0
hnComments: 0
buzz: 0
---

How Netflix sandboxed agents without slowing developers down Alex Burnos , Ian Haken , Josh Leder , Justice Cassel , Scott Behrens At Netflix we embrace AI agents for tasks ranging from internal productivity to member-facing workflows. Our infrastructure trusts developers. When agents act on a developer’s behalf, they inherit that trust without the judgment the developer would bring. To make the problem more interesting, we let developers choose agentic harnesses and models based on their needs, rather than corporate mandates. This meant the attack surface was effectively unbounded. It would not be sufficient to integrate whatever security mechanisms we come up with into a single harness; it had to be repeated for every framework our internal audience chose to use. What is a secure agent and how do we get there? We consider an agent secure when: It has a unique identity, allowing us to d

*Reproduced from the Netflix Tech feed. No model was used to write this entry — follow the link for the full article.*
