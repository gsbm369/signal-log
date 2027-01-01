---
title: "Three stable kernels for Wednesday"
description: "Greg Kroah-Hartman has announced the release of the 6.12.124 , 6.6.167 , and 6.1.197 stable kernels. He has also explained why there was no -rc announcement ahead of their release: I was trying to take it a bit easy over"
pubDate: 2026-12-30T13:59:55+00:00
addedAt: 2027-01-01T12:53:12.095989+00:00
source: "LWN.net"
category: devops_linux
sourceUrl: "https://lwn.net/Articles/1117028/"
tags: ["kernel", "cve"]
heat: 53
score: 0.69566
readMinutes: 1
hnPoints: 0
hnComments: 0
buzz: 0
---

Greg Kroah-Hartman has announced the release of the 6.12.124 , 6.6.167 , and 6.1.197 stable kernels. He has also explained why there was no -rc announcement ahead of their release: I was trying to take it a bit easy over the holiday break, but the constant "why isn't this CVE fix in this older LTS kernel release yet" emails finally wore me down. These releases all contain a few handfuls of known kernel bugfixes that have all been in newer kernel releases (i.e. 6.18.y and newer) and so users of those kernels have benefited from those fixes. But for those odd users who still rely on the older LTS releases for some reason, here's some releases for these issues that you are now free to upgrade to in order to feel better (you can just ignore the other few hundred unfixed CVEs in those trees for some reason just fine allowing yourself to stick to these old kernel trees, so hey, whatever makes

*Reproduced from the LWN.net feed. No model was used to write this entry — follow the link for the full article.*
