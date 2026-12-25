---
title: "Shrinking the blast radius of bad config changes: How Grab built canary rollouts"
description: "Introduction A product configuration change can be as impactful as a code deployment, and at Grab we make a lot of them. GrabX, our central product configuration management platform, serves 24,027 active configurations a"
pubDate: 2026-12-23T00:00:00+00:00
addedAt: 2026-12-25T13:07:06.547963+00:00
source: "Grab Engineering"
category: company_eng
sourceUrl: "https://engineering.grab.com/canary-rollout"
tags: ["tech"]
heat: 59
score: 0.74931
readMinutes: 1
image: "https://engineering.grab.com/img/canary-rollout/figure-1.png"
hnPoints: 0
hnComments: 0
buzz: 0
---

Introduction A product configuration change can be as impactful as a code deployment, and at Grab we make a lot of them. GrabX, our central product configuration management platform, serves 24,027 active configurations and processes roughly 634 changes per day. The appeal is obvious: a team can change live product behaviour in minutes without shipping code. The asymmetry is the problem. Code goes through Continuous Integration (CI), staging, and a Canary deployment before it reaches everyone; a configuration change goes through schema validation and an approval, and then it is live for every matching user at once. Our past incident reviews show what that costs. A change reaches full exposure, a business metric degrades, someone notices manually, often through a customer report rather than an alert, and engineers then have to work out which change caused it before they can safely reverse

*Reproduced from the Grab Engineering feed. No model was used to write this entry — follow the link for the full article.*
