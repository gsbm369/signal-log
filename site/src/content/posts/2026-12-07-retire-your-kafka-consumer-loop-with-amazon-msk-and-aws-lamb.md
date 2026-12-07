---
title: "Retire your Kafka consumer loop with Amazon MSK and AWS Lambda"
description: "Migrating a hand-built Kafka consumer loop to Amazon MSK and AWS Lambda moves polling, work claiming, retries, and dead-lettering from code you operate into configuration you set. This post shows which pieces become mana"
pubDate: 2026-12-07T14:43:57+00:00
addedAt: 2026-12-07T17:06:36.970504+00:00
source: "AWS Architecture"
category: company_eng
sourceUrl: "https://aws.amazon.com/blogs/architecture/retire-your-kafka-consumer-loop-with-amazon-msk-and-aws-lambda/"
tags: ["aws"]
heat: 86
score: 1.39565
readMinutes: 1
image: "https://d2908q01vomqb2.cloudfront.net/fc074d501302eb2b93e2554793fcaf50b3bf7291/2026/11/23/ARCHBLOG-1675-1.png"
imageAlt: "A hand-built Kafka consumer where worker threads, a sweeper, and a retry job contend over one relational store holding queue, claim, retry, and intake state"
hnPoints: 0
hnComments: 0
buzz: 0
---

Migrating a hand-built Kafka consumer loop to Amazon MSK and AWS Lambda moves polling, work claiming, retries, and dead-lettering from code you operate into configuration you set. This post shows which pieces become managed and which stay yours, plus three event source mapping behaviors that are easy to get wrong.

*Reproduced from the AWS Architecture feed. No model was used to write this entry — follow the link for the full article.*
