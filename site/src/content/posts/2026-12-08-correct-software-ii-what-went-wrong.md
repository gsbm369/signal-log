---
title: "Correct Software II: What Went Wrong"
description: "Correct Software II: What Went Wrong Liveness. In my last post on Building Correct Systems Software I described the work I’d done on testing and verifying lease client , a time-based lock client for DynamoDB and DSQL."
pubDate: 2026-12-08T00:00:00+00:00
addedAt: 2026-12-14T19:01:23.275609+00:00
source: "Marc Brooker"
category: system_design
sourceUrl: "http://brooker.co.za/blog/2026/12/08/incorrectness.html"
tags: ["tech"]
heat: 46
score: 0.48486
readMinutes: 1
hnPoints: 0
hnComments: 0
buzz: 0
---

Correct Software II: What Went Wrong Liveness. In my last post on Building Correct Systems Software I described the work I’d done on testing and verifying lease client , a time-based lock client for DynamoDB and DSQL. In the post, I said this: This code is likely to have the lowest bug density of any code I’ve written in 30 years of writing software for money. And that’s despite me not having read or reviewed a single line of the implementation. Since then, I’ve closed 37 issues, at least 35 of which were real. How did this small amount of low-bug density code come to have 35 issues? What did we miss? Did that change my opinion of the approach? What were the bugs, and where did they come from? Of the 37 issues, only one was a real safety bug. More on that later. The others were a mix. Some documentation gaps, some proof coverage gaps, some build script bugs, some misunderstandings. The m

*Reproduced from the Marc Brooker feed. No model was used to write this entry — follow the link for the full article.*
