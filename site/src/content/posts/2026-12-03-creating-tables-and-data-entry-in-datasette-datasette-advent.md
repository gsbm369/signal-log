---
title: "Creating tables and data entry in Datasette (Datasette Advent Day 3)"
description: "Creating tables and data entry in Datasette (Datasette Advent Day 3) Today's video covers creating tables in Datasette, inserting and updating data, altering tables, and setting up foreign key and many-to-many relationsh"
pubDate: 2026-12-03T23:59:21+00:00
addedAt: 2026-12-04T03:01:22.340290+00:00
source: "Simon Willison"
category: ai
sourceUrl: "https://simonwillison.net/2026/Dec/3/creating-tables-and-data-entry/"
tags: ["tech"]
heat: 70
score: 0.90933
readMinutes: 1
image: "https://img.youtube.com/vi/i3dfR7xm3iI/maxresdefault.jpg"
hnPoints: 0
hnComments: 0
buzz: 0
---

Creating tables and data entry in Datasette (Datasette Advent Day 3) Today's video covers creating tables in Datasette, inserting and updating data, altering tables, and setting up foreign key and many-to-many relationships. It also features the new ability to set the "label column" for a table ( added in Datasette 1.0a47 ), so that when that table is included in a relationship Datasette knows which columns to use to summarize it. In this video I used this uvx command to launch Datasette without needing to first install it: uvx --pre datasette sightings.db --create --root The --pre gets me the latest Datasette alpha, --create causes it to create that sightings.db database if it does not yet exist, and the --root option gives me a URL in my terminal I can use to sign in as root, ensuring I have the permissions needed to create and alter tables and insert data. Tags: youtube , datasette

*Reproduced from the Simon Willison feed. No model was used to write this entry — follow the link for the full article.*
