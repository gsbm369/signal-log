---
title: "Inference in Netflix’s Model Serving: From Classical ML to LLMs"
description: "How inference evolved from in-process execution to a unified service built on Triton and the Open Inference Protocol By Rajat Shah , Fan Yang , Daneo Zhang Historically, running a model at Netflix looked like a function "
pubDate: 2026-12-11T17:01:03+00:00
addedAt: 2026-12-12T21:19:11.650492+00:00
source: "Netflix Tech"
category: company_eng
sourceUrl: "https://netflixtechblog.com/inference-in-netflixs-model-serving-from-classical-ml-to-llms-28ba6b9b08f1?source=rss----2615bd06b42e---4"
tags: ["inference"]
heat: 83
score: 1.40079
readMinutes: 1
image: "https://cdn-images-1.medium.com/max/1024/1*XiCUhwch_csf7qKEmb0XOA.png"
hnPoints: 1
hnComments: 0
buzz: 11
---

How inference evolved from in-process execution to a unified service built on Triton and the Open Inference Protocol By Rajat Shah , Fan Yang , Daneo Zhang Historically, running a model at Netflix looked like a function call. The inference step, which executes the trained model, ran in the same JVM environment as the rest of the model serving workflow, and for a long time, that kept things simple. As models became more compute-heavy, we started to hit limits: the runtimes we needed lacked a Java implementation, models competed for the same thread pools and memory, and the only way to scale inference was to scale the entire serving application. This post covers how we moved inference out of the process, what that cost us, and how we built a single inference path for classical ML, deep learning, and LLMs. This is the second post in our series on ML model serving at Netflix. The first post

*Reproduced from the Netflix Tech feed. No model was used to write this entry — follow the link for the full article.*
