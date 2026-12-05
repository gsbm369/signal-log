---
title: "Temporary credentials travel with requests"
description: "Securing your API keys is an annoying affair. We're all guilty of making one big credential and then reusing it across different agents and services because it's just convenient ."
pubDate: 2026-12-01T00:00:00+00:00
addedAt: 2026-12-03T23:44:06.008537+00:00
source: "Xe Iaso"
category: deep_dives
sourceUrl: "https://www.tigrisdata.com/blog/temp-creds/"
tags: ["tech"]
heat: 59
score: 0.63225
readMinutes: 1
hnPoints: 2
hnComments: 0
buzz: 18
---

Securing your API keys is an annoying affair. We're all guilty of making one big credential and then reusing it across different agents and services because it's just convenient . Hell, I'm guilty of this even though I have enough SRE experience to know that doing so is a bad idea. What if it was easy to just make temporary credentials that you can use from anywhere and rest easy knowing that they will expire at some point? This is why we've developed Temporary Credentials . They're like the wristband at a music festival. Our STS endpoint checks your admission ticket (an access key) at the door, gives your agent the wristband, and then it's off to do whatever it wants and can get back into its bucket easily with just the wristband. The catch is that the wristband never stops being tied to your ticket. Every time your agent flashes it, Tigris checks your ticket too, so if you cancel the t

*Reproduced from the Xe Iaso feed. No model was used to write this entry — follow the link for the full article.*
