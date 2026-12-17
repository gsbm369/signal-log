---
title: "Announcing rustup 1.29.4"
description: "The rustup team has published a new point release of rustup, 1.29.4. Rustup is the recommended tool to install Rust , a programming language that empowers everyone to build reliable and efficient software."
pubDate: 2026-12-17T00:00:00+00:00
addedAt: 2026-12-17T20:45:49.005295+00:00
source: "Rust Blog"
category: languages
sourceUrl: "https://blog.rust-lang.org/2026/12/17/Rustup-1.29.4/"
tags: ["rust"]
heat: 70
score: 1.0556
readMinutes: 1
image: "https://www.rust-lang.org/static/images/rust-social.jpg"
hnPoints: 2
hnComments: 0
buzz: 18
---

The rustup team has published a new point release of rustup, 1.29.4. Rustup is the recommended tool to install Rust , a programming language that empowers everyone to build reliable and efficient software. What's new in rustup 1.29.4 This is a small release which brings the following changes: rustls and OpenSSL are updated to make rustup use post-quantum cryptography key exchange algorithms whenever possible. See also Rust, Post-Quantum Cryptography, and You . rustup-init 's auto-installation of MSVC on Windows now defaults to Visual Studio 2026 and supports ARM64 hosts. How to update If you have a previous version of rustup installed, getting the new one is as easy as stopping any programs which may be using rustup (e.g. closing your IDE) and running: $ rustup self update Rustup will also automatically update itself at the end of a normal toolchain update: $ rustup update For this parti

*Reproduced from the Rust Blog feed. No model was used to write this entry — follow the link for the full article.*
