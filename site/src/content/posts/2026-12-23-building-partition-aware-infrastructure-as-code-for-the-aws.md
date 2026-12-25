---
title: "Building partition-aware infrastructure as code for the AWS European Sovereign Cloud"
description: "Build one CDK or Terraform codebase and one pipeline that deploy the same workload to AWS Regions and to the AWS European Sovereign Cloud. This post covers four principles for partition-aware infrastructure as code and i"
pubDate: 2026-12-23T21:49:43+00:00
addedAt: 2026-12-25T13:07:06.547760+00:00
source: "AWS Architecture"
category: company_eng
sourceUrl: "https://aws.amazon.com/blogs/architecture/building-partition-aware-infrastructure-as-code-for-the-aws-european-sovereign-cloud/"
tags: ["aws", "terraform"]
heat: 82
score: 1.29332
readMinutes: 1
image: "https://d2908q01vomqb2.cloudfront.net/fc074d501302eb2b93e2554793fcaf50b3bf7291/2026/12/21/ARCHBLOG-1777-1.png"
imageAlt: "esc-preflight scan of the sample CloudFormation template for eusc-de-east-1, listing required changes by tier"
hnPoints: 0
hnComments: 0
buzz: 0
---

Build one CDK or Terraform codebase and one pipeline that deploy the same workload to AWS Regions and to the AWS European Sovereign Cloud. This post covers four principles for partition-aware infrastructure as code and introduces esc-preflight, an open source CLI that scans your templates, CDK assembly, or Terraform plan before you deploy.

*Reproduced from the AWS Architecture feed. No model was used to write this entry — follow the link for the full article.*
