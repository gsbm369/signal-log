---
title: "Pinecone Introduces Open Source Vector Search Extension for PostgreSQL"
description: "Pinecone has announced pg_pinecone, an open source PostgreSQL extension that adds vector search to existing pgvector columns without requiring a Pinecone account. Its native engine uses an IVF index with RaBitQ quantizat"
pubDate: 2026-11-29T08:08:00+00:00
addedAt: 2026-11-29T10:00:39.658704+00:00
source: "InfoQ"
category: system_design
sourceUrl: "https://www.infoq.com/news/2026/11/pinecone-postgresql-vector/?utm_campaign=infoq_content&utm_source=infoq&utm_medium=feed&utm_term=global"
tags: ["postgresql"]
heat: 100
score: 1.39168
readMinutes: 1
image: "https://res.infoq.com/news/2026/11/pinecone-postgresql-vector/en/headerimage/generatedHeaderImage-1794852803545.jpg"
hnPoints: 0
hnComments: 0
buzz: 0
---

Pinecone has announced pg_pinecone, an open source PostgreSQL extension that adds vector search to existing pgvector columns without requiring a Pinecone account. Its native engine uses an IVF index with RaBitQ quantization and applies filters during search rather than after candidate retrieval, addressing a limitation of pgvector's HNSW approach for selective queries. By Renato Losio

*Reproduced from the InfoQ feed. No model was used to write this entry — follow the link for the full article.*
