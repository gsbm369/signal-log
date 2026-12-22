---
title: "Kubernetes v1.38: kubectl user preferences (kuberc) are now stable"
description: "Kubernetes has always been rather strict when it comes to backwards compatibility. You can read about it in the version skew policy or in the deprecation policy ."
pubDate: 2026-12-21T18:30:00+00:00
addedAt: 2026-12-22T20:40:44.438713+00:00
source: "Kubernetes Blog"
category: devops_linux
sourceUrl: "https://kubernetes.io/blog/2026/12/21/kubernetes-v1-38-kubectl-kuberc-stable/"
tags: ["kubernetes"]
heat: 63
score: 1.15422
readMinutes: 1
hnPoints: 0
hnComments: 0
buzz: 0
---

Kubernetes has always been rather strict when it comes to backwards compatibility. You can read about it in the version skew policy or in the deprecation policy . On the one hand, this strong guarantee ensures that our users can always rely on kubectl's behavior to be consistent across versions. At the same time, this puts a lot of pressure on the kubectl maintainers to ensure that this statement remains true. Unfortunately, sometimes this means not being able to introduce breaking changes, even when they would protect users from unintentional deletions. kuberc solves this by letting each user opt into safer behavior, without breaking anyone else's scripts. That's why, on behalf of Kubernetes SIG CLI, I'm excited to announce that kubectl user preferences ( kuberc ) are graduating to stable in the 1.38 release. The functionality of kuberc can be divided into three main categories: Aliases

*Reproduced from the Kubernetes Blog feed. No model was used to write this entry — follow the link for the full article.*
