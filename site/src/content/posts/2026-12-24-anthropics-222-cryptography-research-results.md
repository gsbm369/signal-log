---
title: "Anthropic’s 222 Cryptography Research Results"
description: "Without fanfare or explanation, Anthropic created a Github repository with 222 cryptography research papers. Initial perusals aren t very positive: Takeaway: AI-assisted theorem proving is genuinely useful for formalizin"
pubDate: 2026-12-24T12:07:46+00:00
addedAt: 2026-12-25T13:07:06.549972+00:00
source: "Schneier"
category: security
sourceUrl: "https://www.schneier.com/blog/archives/2026/12/anthropics-222-cryptography-research-results.html"
tags: ["anthropic", "rust"]
heat: 67
score: 0.92019
readMinutes: 1
hnPoints: 0
hnComments: 0
buzz: 0
---

Without fanfare or explanation, Anthropic created a Github repository with 222 cryptography research papers. Initial perusals aren t very positive: Takeaway: AI-assisted theorem proving is genuinely useful for formalizing well-scoped mathematics, and some of the pure-math and complexity notes in this repository check out cleanly. What breaks down here is the gap between volume-driven headlines and engineering reality. In the theoretical notes, public-key encryption from symmetric cryptography repeatedly turns out to mean unrunnable constructions with 2^2^2^2^42,000-bit keys built on broken MACs or universe-wide toy ciphers. In the applied notes that touch NIST standards and shipping Rust code, the same Lean badges sit over quantum reductions slower than brute force (000007), quantum password proofs that collapse after 80,700 logins (000005), modified NIST finalists that assume away their

*Reproduced from the Schneier feed. No model was used to write this entry — follow the link for the full article.*
