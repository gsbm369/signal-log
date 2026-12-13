---
title: "How Bajaj General Insurance achieved sub-second log search with Amazon OpenSearch Service"
description: "Bajaj General Insurance modernized its centralized observability platform with Amazon OpenSearch Service, moving off a 15 TB PostgreSQL backend. Learn how tiered storage, Amazon ElastiCache for Redis, and OpenSearch Dash"
pubDate: 2026-12-07T16:11:10+00:00
addedAt: 2026-12-13T18:33:16.042803+00:00
source: "AWS Architecture"
category: company_eng
sourceUrl: "https://aws.amazon.com/blogs/architecture/how-bajaj-general-insurance-achieved-sub-second-log-search-with-amazon-opensearch-service/"
tags: ["observability", "postgresql", "redis"]
heat: 67
score: 0.72274
readMinutes: 1
image: "https://d2908q01vomqb2.cloudfront.net/fc074d501302eb2b93e2554793fcaf50b3bf7291/2026/08/21/ARCHBLOG-1585-1.jpeg"
imageAlt: "Legacy architecture: microservices on Amazon ECS send logs through an AOP interceptor to self-hosted Redis on Amazon EC2, a custom writer stores them in Amazon RDS for PostgreSQL, and a single custom API serves all queries"
hnPoints: 0
hnComments: 0
buzz: 0
---

Bajaj General Insurance modernized its centralized observability platform with Amazon OpenSearch Service, moving off a 15 TB PostgreSQL backend. Learn how tiered storage, Amazon ElastiCache for Redis, and OpenSearch Dashboards cut log search from tens of seconds to milliseconds and gave every engineering team self-service access.

*Reproduced from the AWS Architecture feed. No model was used to write this entry — follow the link for the full article.*
