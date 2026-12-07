---
title: "JEP 546 Lets ZGC Size Its Own Heap in JDK 28, Behind an Opt-In Flag"
description: "JEP 546 adds opt-in adaptive heap sizing to ZGC in JDK 28. With -XX:+ZAdaptiveHeapSizing, the collector sizes the heap itself within nearly all of physical memory, tunable via -XX:ZGCIntensity."
pubDate: 2026-12-07T15:35:00+00:00
addedAt: 2026-12-07T17:06:36.972850+00:00
source: "InfoQ"
category: system_design
sourceUrl: "https://www.infoq.com/news/2026/12/jep-546-jdk-28/?utm_campaign=infoq_content&utm_source=infoq&utm_medium=feed&utm_term=global"
tags: ["tech"]
heat: 63
score: 0.84468
readMinutes: 1
image: "https://res.infoq.com/news/2026/12/jep-546-jdk-28/en/headerimage/generatedHeaderImage-1796589673429.jpg"
hnPoints: 0
hnComments: 0
buzz: 0
---

JEP 546 adds opt-in adaptive heap sizing to ZGC in JDK 28. With -XX:+ZAdaptiveHeapSizing, the collector sizes the heap itself within nearly all of physical memory, tunable via -XX:ZGCIntensity. It supplies the 2 MB initial heap behind JEP 545's startup gains. By A N M Bazlur Rahman

*Reproduced from the InfoQ feed. No model was used to write this entry — follow the link for the full article.*
