---
title: "LLM UI Smells & How to Avoid Them"
description: "LLM UI Smells How to Avoid Them Everyone is familiar with the tells of LLM-generated text - \"worth naming\", \"No X, no Y\", \"that's why X mattered\", etc . The more you lean into tools like Claude to help with UI design the"
pubDate: 2026-12-07T05:33:18+00:00
addedAt: 2026-12-07T10:00:50.668217+00:00
source: "Simon Willison"
category: ai
sourceUrl: "https://simonwillison.net/2026/Dec/7/llm-ui-smells/"
tags: ["llm", "claude"]
heat: 75
score: 1.46981
readMinutes: 1
hnPoints: 0
hnComments: 0
buzz: 0
---

LLM UI Smells How to Avoid Them Everyone is familiar with the tells of LLM-generated text - "worth naming", "No X, no Y", "that's why X mattered", etc . The more you lean into tools like Claude to help with UI design the more you start to notice the tells that show up in that context as well. Taylor Finley collected a bunch of these in this handy Gist. There are plenty that I've encountered in my own experiments : Monospace "Eyebrows" Tactical Furniture - those weird little ALL CAPS sub-headings that Claude loves to put at the top of a page or section. Context Leakage in Copy Headers where the model can't resist adding "All files processed locally in your browser" to any tool that uses input tye="file" without uploading to a server. "Fingernail" Cards Card Inception - Claude loves those cards with a colored curved border on the top! Performative Marketing Copy , which Taylor describes as

*Reproduced from the Simon Willison feed. No model was used to write this entry — follow the link for the full article.*
