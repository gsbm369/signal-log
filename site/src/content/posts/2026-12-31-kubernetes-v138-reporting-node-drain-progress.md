---
title: "Kubernetes v1.38: Reporting Node Drain Progress"
description: "When a Kubernetes administrator runs kubectl drain on a Node, the operation is visible through the command's output. There are also signs that the Node is cordoned and that Pods are being evicted, but there is no clear s"
pubDate: 2026-12-31T18:30:00+00:00
addedAt: 2027-01-01T12:53:12.095809+00:00
source: "Kubernetes Blog"
category: devops_linux
sourceUrl: "https://kubernetes.io/blog/2026/12/31/kubernetes-v1-38-kubectl-drain-node-conditions/"
tags: ["kubernetes"]
heat: 75
score: 1.24413
readMinutes: 1
hnPoints: 0
hnComments: 0
buzz: 0
---

When a Kubernetes administrator runs kubectl drain on a Node, the operation is visible through the command's output. There are also signs that the Node is cordoned and that Pods are being evicted, but there is no clear signal showing when the command completes or whether a drain is in fact ongoing. Other components would benefit from knowing whether a Node is currently being drained and whether its drain criteria have been met. Kubernetes v1.38 adds an alpha capability that lets kubectl drain publish that context through two well-known Node lifecycle conditions : DrainInProgress and Drained . This is the next step in Specialized Lifecycle Management , a broader effort to give cluster administrators and ecosystem components better tools to manage the Node's lifecycle. A shared signal for Node lifecycle Kubernetes already exposes several signals about a Node. The Ready condition reports wh

*Reproduced from the Kubernetes Blog feed. No model was used to write this entry — follow the link for the full article.*
