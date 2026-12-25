---
title: "Hosting a Tor onion service with Nginx on Fedora Linux"
description: "While experimenting, I decided to put a site on the Tor network. The address is a .onion with 56 characters before the suffix (you have probably seen something like ...kakjda.onion), served by an Nginx that listens only "
pubDate: 2026-12-23T08:00:00+00:00
addedAt: 2026-12-25T13:07:06.548410+00:00
source: "Fedora Magazine"
category: devops_linux
sourceUrl: "https://fedoramagazine.org/hosting-a-tor-onion-service-with-nginx-on-fedora-linux/"
tags: ["nginx", "linux"]
heat: 66
score: 0.90253
readMinutes: 1
image: "https://fedoramagazine.org/wp-content/uploads/2026/12/tor_onion-300x127.jpg"
hnPoints: 0
hnComments: 0
buzz: 0
---

While experimenting, I decided to put a site on the Tor network. The address is a .onion with 56 characters before the suffix (you have probably seen something like ...kakjda.onion), served by an Nginx that listens only on loopback. The plumbing is intentionally short: two lines in torrc and one server block. What took time [ ]

*Reproduced from the Fedora Magazine feed. No model was used to write this entry — follow the link for the full article.*
