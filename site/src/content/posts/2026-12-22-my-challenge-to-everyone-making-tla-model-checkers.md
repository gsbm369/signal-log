---
title: "My challenge to everyone making TLA+ model checkers"
description: "Sir, another vibe-coded TLA+ model checker has appeared — Andrew Helwer , every three days now At the beginning of 2026, there were two TLA+ model checkers: TLC (the official one bundled with the tools) and Apalache. As "
pubDate: 2026-12-22T17:07:43+00:00
addedAt: 2026-12-22T20:40:44.438466+00:00
source: "Hillel Wayne"
category: deep_dives
sourceUrl: "https://buttondown.com/hillelwayne/archive/my-challenge-to-everyone-making-tla-model-checkers/"
tags: ["tech"]
heat: 57
score: 0.98547
readMinutes: 1
image: "https://image-generator.buttondown.email/api/emphasize-subject?subject=My%20challenge%20to%20everyone%20making%20TLA%2B%20model%20checkers&amp;author=Computer%20Things&amp;date=2026-12-22&amp;img="
hnPoints: 128
hnComments: 17
buzz: 78
---

Sir, another vibe-coded TLA+ model checker has appeared — Andrew Helwer , every three days now At the beginning of 2026, there were two TLA+ model checkers: TLC (the official one bundled with the tools) and Apalache. As of one week before the end of 2026, there are 22 TLA+ model checkers . Many of them are claiming to check specs 100x faster than TLC, with one claiming 4,500x . 1 I'm not surprised by these numbers. TLC is a Java program from 1997, and while an enormous amount of work has been put into optimizing it, agents are very good at hill-climbing on performance. Hill-climbing is only possible if you know the new checker is correct . To vet correctness, the agents are differential testing their results against TLC on the same spec. And this makes all of the new checkers mostly uninteresting to me, because they can only do what TLC does faster . 2 They can't handle TLA+ features tha

*Reproduced from the Hillel Wayne feed. No model was used to write this entry — follow the link for the full article.*
