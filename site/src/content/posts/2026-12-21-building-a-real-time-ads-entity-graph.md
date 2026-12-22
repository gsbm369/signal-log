---
title: "Building a Real-Time Ads Entity Graph"
description: "By: Gerard Taylor , George Pesmazoglou , Alejandro Quesada and Nathaniel Navarro Everything in Netflix Ads today hangs off a chain of ~100M relationships between 245 entity types and ~65M entity instances. An advertiser "
pubDate: 2026-12-21T18:20:37+00:00
addedAt: 2026-12-22T20:40:44.438297+00:00
source: "Netflix Tech"
category: company_eng
sourceUrl: "https://netflixtechblog.com/building-a-real-time-ads-entity-graph-68e747e53371?source=rss----2615bd06b42e---4"
tags: ["tech"]
heat: 52
score: 0.85242
readMinutes: 1
image: "https://cdn-images-1.medium.com/max/1024/1*nYYOGO6f_et4tF7_Q3IQ4g.png"
hnPoints: 0
hnComments: 0
buzz: 0
---

By: Gerard Taylor , George Pesmazoglou , Alejandro Quesada and Nathaniel Navarro Everything in Netflix Ads today hangs off a chain of ~100M relationships between 245 entity types and ~65M entity instances. An advertiser buys through one or more ad accounts, each account holds campaigns (the contracts that say what the advertiser has bought), and each campaign breaks down into line items, the units that are targeted, priced and delivered. Any one of these entities is easy to describe on their own. Often the most important questions span across them: Which line items under this advertiser are pacing behind plan this quarter? Which advertisers have line items at risk of under-delivering this quarter? If a campaign changes, what else changes with it? These entities all live and are owned and operated by various teams contributing to Netflix’s Federated GraphQL (GQL) Gateway . This presents s

*Reproduced from the Netflix Tech feed. No model was used to write this entry — follow the link for the full article.*
