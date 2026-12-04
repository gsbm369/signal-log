---
title: "A Correctness Approach for Modern Systems Software"
description: "A Correctness Approach for Modern Systems Software In 2026. Next year, who knows?"
pubDate: 2026-11-30T00:00:00+00:00
addedAt: 2026-12-04T03:01:22.345030+00:00
source: "Marc Brooker"
category: system_design
sourceUrl: "http://brooker.co.za/blog/2026/11/30/correctness.html"
tags: ["aws"]
heat: 61
score: 0.7261
readMinutes: 1
hnPoints: 3
hnComments: 0
buzz: 22
---

A Correctness Approach for Modern Systems Software In 2026. Next year, who knows? When I speak to AWS customers, especially developers and technology leaders, the most common question I get is: how do I ship high quality code now? Or it’s variants: how do I avoid shipping slop? What does testing look like now? Do I still need code review for quality? Etc. This is an important question for software of all kinds, but most critical for what I’d call systems software . The low-level components that we build other components on top of. Databases, schedulers, object stores. That kind of thing. In this post, I dive into lease client , a distributed lock client backed by Aurora DSQL or DynamoDB. lease client is a useful piece of software in its own right (the Java predecessor has over 500 stars, and many more downloads), but I primarily built it as an example of what I consider today’s best prac

*Reproduced from the Marc Brooker feed. No model was used to write this entry — follow the link for the full article.*
