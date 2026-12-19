---
title: "Generative Recommendation at Netflix with Semantic IDs"
description: "By Sejoon Oh, Fernando Amat Gil, Evan Smothers, Dan Iter, Mark Thornburg, Dawit Mureja Argaw, Sourabh Medapati, Thea Wang, Ria Verma, Qiuling Xu, Harshit Syal, Ehsan Gholami, Moumita Bhattacharya, and Ashish Rastogi A ne"
pubDate: 2026-12-19T11:16:31+00:00
addedAt: 2026-12-19T11:41:20.610160+00:00
source: "Netflix Tech"
category: company_eng
sourceUrl: "https://netflixtechblog.com/generative-recommendation-at-netflix-with-semantic-ids-8626c8d802f4?source=rss----2615bd06b42e---4"
tags: ["llm"]
heat: 66
score: 1.03412
readMinutes: 1
image: "https://cdn-images-1.medium.com/max/1024/1*1M8jOLbOfP4tG3IfWwV1GQ.png"
hnPoints: 0
hnComments: 0
buzz: 0
---

By Sejoon Oh, Fernando Amat Gil, Evan Smothers, Dan Iter, Mark Thornburg, Dawit Mureja Argaw, Sourabh Medapati, Thea Wang, Ria Verma, Qiuling Xu, Harshit Syal, Ehsan Gholami, Moumita Bhattacharya, and Ashish Rastogi A newly released show arrives with a synopsis, a cast, and plenty of information about its story. What it does not yet have is much viewing history. For a recommender, that makes finding the right audience harder. At Netflix, we are exploring how a large language model (LLM) can recommend titles and answer questions about them. Semantic IDs (SIDs) connect the model’s understanding of content to specific catalog entries, including titles without viewing history. In this post, we compare two ways of integrating SIDs into the LLM. In our offline experiments across diverse global users, autoregressive SID prediction (i.e., generating one SID token at a time) offered better recomm

*Reproduced from the Netflix Tech feed. No model was used to write this entry — follow the link for the full article.*
