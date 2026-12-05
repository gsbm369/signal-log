---
title: "Show HN: Weavon, 99.93% Pandoc in 9.3 MB of Rust, 15-50x faster, PDF without TeX"
description: "Hi HN, I built Weavon, a drop-in Pandoc 3.13 replacement written in safe Rust. Pandoc ships as a 195 MB binary, and producing PDFs usually requires installing gigabytes of TeX Live."
pubDate: 2026-12-04T16:03:19+00:00
addedAt: 2026-12-05T20:38:11.568598+00:00
source: "Hacker News Best"
category: aggregators
sourceUrl: "https://github.com/weavon/weavon"
tags: ["rust", "benchmark"]
heat: 38
score: 0.38427
readMinutes: 1
image: "https://repository-images.githubusercontent.com/1451867290/71429674-55da-4630-a09d-e4aca77c5271"
imageAlt: "Drop-in Pandoc 3.13 replacement in safe Rust. 129 formats, Lua 5.4, citeproc, embedded PDF 1.7, RAG chunker, semantic diff, lint, and WebAssembly. - weavon/weavon"
hnPoints: 335
hnComments: 155
buzz: 94
---

Hi HN, I built Weavon, a drop-in Pandoc 3.13 replacement written in safe Rust. Pandoc ships as a 195 MB binary, and producing PDFs usually requires installing gigabytes of TeX Live. Weavon is a single 9.3 MB stripped binary on macOS ARM64 with no runtime dependencies beyond libSystem. It supports all 52 Pandoc 3.13 input formats and 77 output formats, including Lua 5.4.8, LPeg, citeproc, and 194 syntax highlighting languages. Across 65,937 Pandoc 3.13 baseline tests, Weavon matches 65,891 units, or 99.93%, and the remaining 46 differ on purpose. On 1 MB benchmarks on Apple Silicon, it runs 15.3x to 49.7x faster than Pandoc 3.13 with 5.6x to 19.2x lower peak memory. Beyond drop-in Pandoc mode, v0.2.0 includes a pure-Rust embedded PDF engine with Unicode font subsetting, TeX math, SVG rendering, and PDF/A and PDF/UA tags so you don't need TeX Live. It also adds lossless DOCX and PPTX round

*Reproduced from the Hacker News Best feed. No model was used to write this entry — follow the link for the full article.*
