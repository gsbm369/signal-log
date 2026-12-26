---
title: "Adminer Fixes Critical Pre-Auth RCE Flaw, But Official Docker Image Still Ships Vulnerable Version"
description: "Adminer has released version 6.3.4 to close a critical flaw that allowed a visitor without an account to run code on the web server via the login page. The attack goes through the database management tool's PostgreSQL co"
pubDate: 2026-12-25T15:53:47+00:00
addedAt: 2026-12-26T20:59:59.957899+00:00
source: "The Hacker News"
category: security
sourceUrl: "https://thehackernews.com/2026/12/adminer-fixes-critical-pre-auth-rce.html"
tags: ["docker", "vulnerab", "rce", "postgresql"]
heat: 61
score: 1.13151
readMinutes: 1
image: "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEg4_uLFVbjp6P29XsMAVt0_R4fy1GGIyRG9a9A2hFbsKmWBT2NnxnsK8z_hpKmHVKEHUpy09oy04-sEbEl1Tp1ZhZ4GBCow-MRTiLsZUMuv4N__gfyuV7LkE1CzkHgOhvJqAtM64n65GGNxcxbVIlNJPhT-bv3OrrUGJ9U1x04ZqehnwFjHUPrhv9AJARY/s1600/adminer.jpg"
hnPoints: 0
hnComments: 0
buzz: 0
---

Adminer has released version 6.3.4 to close a critical flaw that allowed a visitor without an account to run code on the web server via the login page. The attack goes through the database management tool's PostgreSQL connection code. Its maintainer rates the flaw 9.8 out of 10 in a security advisory published today and says the official Docker image is affected as it ships. Updating the usual

*Reproduced from the The Hacker News feed. No model was used to write this entry — follow the link for the full article.*
