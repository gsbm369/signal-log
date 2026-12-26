---
title: "When OpenTelemetry context survives a message broker, and when it doesn’t"
description: "A request comes in over HTTP, a service publishes a message to Kafka, and another service picks it up. Both services create spans and nothing logs an error."
pubDate: 2026-12-25T12:00:00+00:00
addedAt: 2026-12-26T20:59:59.955417+00:00
source: "CNCF"
category: devops_linux
sourceUrl: "https://www.cncf.io/blog/2026/12/25/when-opentelemetry-context-survives-a-message-broker-and-when-it-doesnt/"
tags: ["tech"]
heat: 43
score: 0.61867
readMinutes: 1
image: "https://www.cncf.io/wp-content/uploads/2026/12/image-077b67b6.png"
imageAlt: "Extracting the headers isn"
hnPoints: 0
hnComments: 0
buzz: 0
---

A request comes in over HTTP, a service publishes a message to Kafka, and another service picks it up. Both services create spans and nothing logs an error. But the consumer s spans are in a different...

*Reproduced from the CNCF feed. No model was used to write this entry — follow the link for the full article.*
