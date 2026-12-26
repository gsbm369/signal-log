---
title: "Kubernetes v1.38: Seccomp profiles from OCI registries (alpha)"
description: "A seccomp profile restricts which system calls a container can make. Kubernetes v1.38 lets a Pod pull its seccomp profile from an OCI registry, the same way it pulls its container images."
pubDate: 2026-12-22T18:30:00+00:00
addedAt: 2026-12-26T20:59:59.955525+00:00
source: "Kubernetes Blog"
category: devops_linux
sourceUrl: "https://kubernetes.io/blog/2026/12/22/kubernetes-v1-38-seccomp-profiles-from-oci-registries-alpha/"
tags: ["kubernetes"]
heat: 41
score: 0.57533
readMinutes: 1
hnPoints: 0
hnComments: 0
buzz: 0
---

A seccomp profile restricts which system calls a container can make. Kubernetes v1.38 lets a Pod pull its seccomp profile from an OCI registry, the same way it pulls its container images. With the alpha SecurityProfileOCI feature gate enabled, you set the type of the seccompProfile to OCI and point oci.ref at a profile that you published to a registry. The container runtime merges the pulled profile with a base profile on the node, so a profile from a registry can make a workload stricter, but never looser. The feature needs support in the container runtime. CRI-O supports it starting with v1.38, and containerd support is in progress (see container runtime support ). Why pull seccomp profiles from a registry? A Localhost seccomp profile has to exist as a file on every node that might run the Pod. Getting it there means baking it into the node image, copying it with a privileged DaemonSet

*Reproduced from the Kubernetes Blog feed. No model was used to write this entry — follow the link for the full article.*
