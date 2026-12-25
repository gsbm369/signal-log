---
title: "Kubernetes v1.38: Per-Pod PID Limits in Alpha"
description: "Kubernetes v1.38 introduces an Alpha feature that lets individual Pods set their own process ID (PID) limits. This builds on the node-level PID limiting that has been available since Kubernetes 1.14, filling a gap that c"
pubDate: 2026-12-23T18:30:00+00:00
addedAt: 2026-12-25T13:07:06.548294+00:00
source: "Kubernetes Blog"
category: devops_linux
sourceUrl: "https://kubernetes.io/blog/2026/12/23/kubernetes-v1-38-per-pod-pid-limits/"
tags: ["kubernetes"]
heat: 70
score: 0.98526
readMinutes: 1
hnPoints: 0
hnComments: 0
buzz: 0
---

Kubernetes v1.38 introduces an Alpha feature that lets individual Pods set their own process ID (PID) limits. This builds on the node-level PID limiting that has been available since Kubernetes 1.14, filling a gap that cluster operators and application developers have felt as workloads have grown more diverse. The problem: one limit fits all Kubernetes nodes have a finite number of process IDs to share among all Pods and system daemons. Since Kubernetes 1.14, cluster administrators can set a per-pod PID budget through the kubelet's podPidsLimit configuration, capping how many PIDs any single Pod can consume on a node. This protects the node from runaway processes and fork bombs. The node-level cap works well as a safety ceiling, but it has a limitation: it applies equally to every Pod on the node. Modern clusters often host a mix of workloads with very different PID requirements: Restric

*Reproduced from the Kubernetes Blog feed. No model was used to write this entry — follow the link for the full article.*
