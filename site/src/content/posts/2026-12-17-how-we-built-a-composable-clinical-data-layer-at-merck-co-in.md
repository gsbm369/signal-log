---
title: "How we built a composable clinical data layer at Merck & Co., Inc"
description: "Merck and AWS Professional Services built the Clinical Data Layer, a serverless platform that separates reusable clinical data-processing capabilities from the workflows that use them. This post walks through the archite"
pubDate: 2026-12-17T18:37:53+00:00
addedAt: 2026-12-17T20:45:49.003670+00:00
source: "AWS Architecture"
category: company_eng
sourceUrl: "https://aws.amazon.com/blogs/architecture/how-we-built-a-composable-clinical-data-layer-at-merck-co-inc/"
tags: ["aws"]
heat: 67
score: 0.97322
readMinutes: 1
image: "https://d2908q01vomqb2.cloudfront.net/fc074d501302eb2b93e2554793fcaf50b3bf7291/2026/12/16/ARCHBLOG-1707-1.png"
imageAlt: "Five pipeline stages from EDC capture through ingestion, medical coding, SDTM transformation, and database lock and release. A masking-and-blinding policy band connects to the coding, SDTM, and lock stages. Coding and lock are human-in-the-loop. SDTM runs autonomously from human-authored specifications."
hnPoints: 0
hnComments: 0
buzz: 0
---

Merck and AWS Professional Services built the Clinical Data Layer, a serverless platform that separates reusable clinical data-processing capabilities from the workflows that use them. This post walks through the architecture and shows how specification-driven composition generates standardized submission datasets inside database lock.

*Reproduced from the AWS Architecture feed. No model was used to write this entry — follow the link for the full article.*
