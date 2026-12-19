---
title: "crates.io: API changes for crate versions"
description: "TL;DR On 2027-02-01 , GET /api/v1/crates/{name} will stop returning versions, keywords and categories by default. On the same day, GET /api/v1/crates/{name}/versions will always be paginated, with 10 versions per page by"
pubDate: 2026-12-18T00:00:00+00:00
addedAt: 2026-12-19T11:41:20.611217+00:00
source: "Rust Blog"
category: languages
sourceUrl: "https://blog.rust-lang.org/2026/12/18/crates-io-api-crate-versions/"
tags: ["tech"]
heat: 60
score: 0.86309
readMinutes: 1
image: "https://www.rust-lang.org/static/images/rust-social.jpg"
hnPoints: 3
hnComments: 0
buzz: 22
---

TL;DR On 2027-02-01 , GET /api/v1/crates/{name} will stop returning versions, keywords and categories by default. On the same day, GET /api/v1/crates/{name}/versions will always be paginated, with 10 versions per page by default. API clients that ignore meta.next_page will silently miss versions after this change. If you need the list of versions of a crate, consider using the sparse index instead, which has no rate limits. cargo does not use these endpoints and is unaffected. What is changing? GET /api/v1/crates/{name} currently returns everything we know about a crate, unless the include query parameter asks for something more specific. After the change, the default response will be the same as for ?include=downloads today: The versions , keywords and categories fields will be null , both at the top level and inside the crate object. Our OpenAPI description already declares these field

*Reproduced from the Rust Blog feed. No model was used to write this entry — follow the link for the full article.*
