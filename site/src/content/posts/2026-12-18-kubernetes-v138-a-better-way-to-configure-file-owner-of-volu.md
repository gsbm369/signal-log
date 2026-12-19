---
title: "Kubernetes v1.38: A Better Way to Configure File Owner of Volume Files"
description: "With the recent release Kubernetes v1.38, file user ownership (UID) fields for configMap , secret , downwardAPI and projected volumes were promoted to beta. This feature is enabled by default via the AtomicWriteVolumeUse"
pubDate: 2026-12-18T18:30:00+00:00
addedAt: 2026-12-19T11:41:20.610433+00:00
source: "Kubernetes Blog"
category: devops_linux
sourceUrl: "https://kubernetes.io/blog/2026/12/18/kubernetes-v1-38-atomic-write-volume-user-fields-beta/"
tags: ["kubernetes"]
heat: 75
score: 1.25856
readMinutes: 1
hnPoints: 0
hnComments: 0
buzz: 0
---

With the recent release Kubernetes v1.38, file user ownership (UID) fields for configMap , secret , downwardAPI and projected volumes were promoted to beta. This feature is enabled by default via the AtomicWriteVolumeUserFields feature gate. The problem Many popular software requires strict file ownerships, such as MongoDB replica set key files and SSHD host keys . The existing implementation creates files owned by root and therefore not satisfying such ownership requirements. A known workaround involves running initContainers as root to perform chown . However, this workaround is not feasible in clusters that enforce Pods to meet the restricted Pod Security Standard. Requiring that Pods meet the restricted standard means that all of their containers, even init containers and sidecars, must run as non-root and drop all capabilities, therefore rendering the workaround impossible. Even in

*Reproduced from the Kubernetes Blog feed. No model was used to write this entry — follow the link for the full article.*
