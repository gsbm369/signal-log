---
title: "Beyond CPU Utilization: Using PSI to Diagnose Kubernetes Resource Contention"
description: "I work on latency-sensitive AI inference services, where understanding why requests slow down matters. CPU utilization is one of the first things I check when investigating performance issues."
pubDate: 2026-12-01T18:00:00+00:00
addedAt: 2026-12-03T23:44:06.008913+00:00
source: "Kubernetes Blog"
category: devops_linux
sourceUrl: "https://kubernetes.io/blog/2026/12/01/using-psi-to-diagnose-kubernetes-resource-contention/"
tags: ["kubernetes", "linux", "inference"]
heat: 72
score: 0.88529
readMinutes: 1
image: "https://kubernetes.io/blog/2026/12/01/using-psi-to-diagnose-kubernetes-resource-contention/psi-utilization-vs-pressure.svg"
imageAlt: "Two bar charts. Left, CPU used in cores: run A 2.00, run B 2.00, run C 0.51, against a node capacity of 2 CPUs. Right, CPU pressure some avg10: run A under 1%, run B 99.6%, run C 75.2%."
hnPoints: 2
hnComments: 0
buzz: 18
---

I work on latency-sensitive AI inference services, where understanding why requests slow down matters. CPU utilization is one of the first things I check when investigating performance issues. But it doesn't tell me whether workloads are waiting for CPU time. That distinction made me interested in Linux Pressure Stall Information (PSI). A node can be fully utilized with two tasks running on two CPUs, or with six tasks competing for those same CPUs. CPU utilization looks similar in both cases, but the amount of waiting can be very different. PSI measures that waiting. Kubernetes exposes PSI through the kubelet, and the metrics are stable from Kubernetes v1.36 . I wanted to see the difference for myself, so I ran the same workload in two configurations on a Kubernetes node restricted to two CPUs. In both runs, kubectl top showed the node using 2001m of CPU, meaning both CPUs were fully bus

*Reproduced from the Kubernetes Blog feed. No model was used to write this entry — follow the link for the full article.*
