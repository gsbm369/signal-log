---
title: "Specular: Push-Button Model Checking of Real-World Systems"
description: "Concurrent and distributed systems (today this is almost any software system) fail in subtle ways. Concurrency is tricky and coordination is hard."
pubDate: 2026-12-21T15:50:17+00:00
addedAt: 2026-12-25T13:07:06.551602+00:00
source: "Murat Demirbas"
category: system_design
sourceUrl: "https://muratbuffalo.blogspot.com/2026/12/specular-push-button-model-checking-of.html"
tags: ["tech"]
heat: 54
score: 0.64652
readMinutes: 1
image: "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjdr20vny0fgZb92OB4yqg9gWseK4SnZpQT9wcEkEpKLBbD8T8Ge0HIX3m4aP5A8Bj6vPM3g1DJf8DLMdXr99rtZOnKSpXJzML8EJcX3uK2nhGlhIB_XsatLQlR3rqm8SMDNONczykRLd3TZgn3Mz80Vr3QC6y22iVs8xeWJaWUgTNwGT7EhdyJ0X_71uU/s72-w400-h176-c/Screenshot%202026-12-20%20at%2010.38.07%E2%80%AFAM.png"
hnPoints: 0
hnComments: 0
buzz: 0
---

Concurrent and distributed systems (today this is almost any software system) fail in subtle ways. Concurrency is tricky and coordination is hard. If you are too strict, you will kill the performance, and if you are too loose, you will have bugs. Moreover, there are faults, network partitions, and partial failures. This means you will have to deal with tons of corner cases. Ordinary tests rarely hit these cases, because tests usually exercise expected paths. Humans are not good at imagining all the ways a system can fail. Just ask Kyle Jepsen . (Hehe, Tim Apple.) Model checking finds these nasty bugs by exploring interleavings, message orderings, and partial failures systematically. But this used to require a lot of expertise, and even with the experts it was prohibitively effort intensive. Writing formal models and invariants for systems like ZooKeeper or Asterinas took months of expert

*Reproduced from the Murat Demirbas feed. No model was used to write this entry — follow the link for the full article.*
