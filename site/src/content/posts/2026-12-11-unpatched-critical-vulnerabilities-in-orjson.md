---
title: "Unpatched critical vulnerabilities in orjson"
description: "Unpatched critical vulnerabilities in orjson Trail of Bits found critical vulnerabilities in the orjson Python/C JSON parsing library, and were unable to get the maintainer to release a patched version. If you use it to "
pubDate: 2026-12-11T08:30:19+00:00
addedAt: 2026-12-13T18:33:16.041595+00:00
source: "Simon Willison"
category: ai
sourceUrl: "https://simonwillison.net/2026/Dec/11/unpatched-critical-vulnerabilities-in-orjson/"
tags: ["vulnerab", "python"]
heat: 64
score: 0.67791
readMinutes: 1
hnPoints: 0
hnComments: 0
buzz: 0
---

Unpatched critical vulnerabilities in orjson Trail of Bits found critical vulnerabilities in the orjson Python/C JSON parsing library, and were unable to get the maintainer to release a patched version. If you use it to handle JSON from untrusted sources (a very common use case for that library) you should act now. Removing it entirely or switching to the new meteorjson fork are two good options. You should also check that none of the software or libraries you use depend on orjson . According to gitranks it's the 155th most popular package on PyPI, with 227 million monthly downloads. Dependents include vLLM, AutoGPT, Streamlit, DSPy and many more. Tags: json , python , security

*Reproduced from the Simon Willison feed. No model was used to write this entry — follow the link for the full article.*
