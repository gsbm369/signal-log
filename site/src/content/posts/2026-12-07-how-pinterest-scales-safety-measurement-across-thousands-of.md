---
title: "How Pinterest Scales Safety Measurement Across Thousands of A/B Experiments"
description: "Zehao Xu | Sr Data Scientist; Kevin O’Sullivan | Staff Data Scientist; Attila Dobi | Sr. Staff Data Scientist; Aravindh Manickavasagam | Staff Technical Program Manager; Tony Paek | Manager II; Data Scientist By calibrat"
pubDate: 2026-12-07T20:01:01+00:00
addedAt: 2026-12-13T18:33:16.042617+00:00
source: "Pinterest Engineering"
category: company_eng
sourceUrl: "https://medium.com/pinterest-engineering/how-pinterest-scales-safety-measurement-across-thousands-of-a-b-experiments-1d588b772f1e?source=rss----4c5a5f6279b6---4"
tags: ["llm"]
heat: 69
score: 0.77133
readMinutes: 1
image: "https://cdn-images-1.medium.com/max/1024/1*095I5O967eB3wwY3uMFhSQ.png"
hnPoints: 0
hnComments: 0
buzz: 0
---

Zehao Xu | Sr Data Scientist; Kevin O’Sullivan | Staff Data Scientist; Attila Dobi | Sr. Staff Data Scientist; Aravindh Manickavasagam | Staff Technical Program Manager; Tony Paek | Manager II; Data Scientist By calibrating once with labels we already produce and reusing that calibration across experiments, Pinterest can measure content prevalence daily across hundreds of experiment arms and global segments without adding labeling cost. Why Prevalence Has to Scale Pinterest tracks the prevalence of impressions across several content attributes e.g., Adult Content, Self‑harm, Graphic Violence, to monitor the health of the platform. Our prevalence pipeline is described in detail in an earlier post, How Pinterest Built a Real‑Time Radar for Violative Content using AI . At a high level, it samples images by impressions and ML model scores, labels each sampled item with an LLM-based judge, an

*Reproduced from the Pinterest Engineering feed. No model was used to write this entry — follow the link for the full article.*
