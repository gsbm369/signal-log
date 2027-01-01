---
title: "Kubernetes v1.38: Scaling API Server Write Throughput by Cutting Allocations"
description: "Whenever a large Kubernetes cluster slows down, etcd usually takes the blame. This however has not been the case for many years as Kubernetes stopped requesting multi-gigabyte unpaginated reads from etcd ."
pubDate: 2026-12-29T18:30:00+00:00
addedAt: 2027-01-01T12:53:12.095903+00:00
source: "Kubernetes Blog"
category: devops_linux
sourceUrl: "https://kubernetes.io/blog/2026/12/29/kubernetes-v1-38-api-server-write-throughput/"
tags: ["kubernetes"]
heat: 57
score: 0.78375
readMinutes: 1
hnPoints: 3
hnComments: 1
buzz: 22
---

Whenever a large Kubernetes cluster slows down, etcd usually takes the blame. This however has not been the case for many years as Kubernetes stopped requesting multi-gigabyte unpaginated reads from etcd . Closing this gap exposed a very different bottleneck. With enough disk performance headroom, etcd is able to sustain very large clusters, while kube-apiserver hits a hard Go garbage collection wall. Updating an object in Kubernetes requires decoding, converting, merging, and encoding the whole object, allocating up to 150× more bytes than the original object size. As a result, even a small update to Pod status can require kube-apiserver to allocate megabytes of data. In large clusters, this easily pushes Go's garbage collector against a contention ceiling and overloads the control plane during traffic bursts. Kubernetes v1.38 begins a community-wide push across SIG API Machinery and SI

*Reproduced from the Kubernetes Blog feed. No model was used to write this entry — follow the link for the full article.*
