---
title: "Kubernetes v1.38: Workload-Aware Scheduling Core Is Now Beta"
description: "AI/ML training, batch processing and other distributed workloads need the scheduler to treat a group of Pods as one unit: place all of it or none of it, keep it close together on the network, and preempt it as a whole ra"
pubDate: 2026-12-17T18:30:00+00:00
addedAt: 2026-12-18T06:38:41.568229+00:00
source: "Kubernetes Blog"
category: devops_linux
sourceUrl: "https://kubernetes.io/blog/2026/12/17/kubernetes-v1-38-workload-aware-scheduling/"
tags: ["kubernetes"]
heat: 88
score: 1.32119
readMinutes: 1
hnPoints: 0
hnComments: 0
buzz: 0
---

AI/ML training, batch processing and other distributed workloads need the scheduler to treat a group of Pods as one unit: place all of it or none of it, keep it close together on the network, and preempt it as a whole rather than Pod by Pod. Since Kubernetes v1.35, the Workload-Aware Scheduling (WAS) effort has been building these capabilities into kube-scheduler , one release at a time. In Kubernetes v1.38, topology-aware scheduling and the CompositePodGroup API graduate to Beta. They join gang scheduling and workload-aware preemption, which got there in v1.37, so for the first time the entire WAS core is in Beta. Workload controllers get a common language for these features, too: the building blocks they embed in their own APIs graduate alongside the core, so gang scheduling or a topology constraint looks the same on a Job, a Deployment, or any other workload whose controller adopts th

*Reproduced from the Kubernetes Blog feed. No model was used to write this entry — follow the link for the full article.*
