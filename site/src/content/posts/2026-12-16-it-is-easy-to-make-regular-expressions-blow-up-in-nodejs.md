---
title: "It is easy to make regular expressions blow up in Node.js"
description: "/^(a+)+$/.test('a'.repeat(30) + 'b'); I timed it on an Apple M4 Max in Node.js 25.9.0 (V8 14.1.146). It takes 4.7 seconds."
pubDate: 2026-12-16T03:45:11+00:00
addedAt: 2026-12-17T20:45:49.004070+00:00
source: "Daniel Lemire"
category: deep_dives
sourceUrl: "https://lemire.me/blog/2026/12/16/each-extra-a-doubles-the-time-of-this-regular-expression/"
tags: ["tech"]
heat: 62
score: 0.84435
readMinutes: 1
image: "https://lemire.me/blog/wp-content/uploads/2026/12/noderegex-cover-150x150.jpg"
hnPoints: 3
hnComments: 0
buzz: 22
---

/^(a+)+$/.test('a'.repeat(30) + 'b'); I timed it on an Apple M4 Max in Node.js 25.9.0 (V8 14.1.146). It takes 4.7 seconds. Let me vary the length. Call the number of a s k. /^(a+)+$/.test('a'.repeat(k) + 'b'); I get k milliseconds 20 4.48 21 9.35 22 18.3 23 36.0 24 71.6 25 145 26 289 27 580 28 Continue reading It is easy to make regular expressions blow up in Node.js

*Reproduced from the Daniel Lemire feed. No model was used to write this entry — follow the link for the full article.*
