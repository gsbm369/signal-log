---
title: "Part 1: Grading an analytics agent like an exam"
description: "Teams across Grab ask an artificial intelligence (AI) agent about fulfilment metrics, and its answers read confidently whether or not they are right. We measure that reliability with an exam written by the analysts who o"
pubDate: 2026-12-09T00:00:00+00:00
addedAt: 2026-12-15T20:25:24.314825+00:00
source: "Grab Engineering"
category: company_eng
sourceUrl: "https://engineering.grab.com/part-1-grading-an-analytics-agent"
tags: ["tech"]
heat: 53
score: 0.6055
readMinutes: 1
image: "https://engineering.grab.com/img/part-1-analytics-agent-evals/figure-1.png"
imageAlt: "Redrawn BriX conversation in which the agent names its sources. Values and identifiers are masked."
hnPoints: 0
hnComments: 0
buzz: 0
---

Teams across Grab ask an artificial intelligence (AI) agent about fulfilment metrics, and its answers read confidently whether or not they are right. We measure that reliability with an exam written by the analysts who own each topic, a triage rule that routes each failure to the person who can fix it, and a human review that stops the agent from fitting its own exam. The short version The first time we graded the agent, it had a correctness score of 15.1%. Four months later the correctness score was 91.4%. Every question has an answer contract: the source, the table, the filters, and the value. Every failed question is routed to the owner who can fix it. A defective question is ruled out first, so nobody fixes the agent for a bad test. Beyond the correctness score, a five-axis performance radar tracks token use and dataset health. We used it to A/B test a change to how the documents are

*Reproduced from the Grab Engineering feed. No model was used to write this entry — follow the link for the full article.*
