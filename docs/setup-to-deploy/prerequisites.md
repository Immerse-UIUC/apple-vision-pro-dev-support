---
title: Prerequisites
status: draft
audience: "Academic developers and technically capable beginners"
applies_to: "Apple Vision Pro; macOS; Xcode"
last_verified: "2026-05-06"
owner: "XR Developer Support Maintainers"
sources: "apple-visionos-docs; apple-xcode-devices-simulator"
confidence: medium
known_issues: "Hardware and OS compatibility should be rechecked against current Apple release notes before workshops."
---

# Prerequisites

Before installing or troubleshooting anything, identify the developer context.

## Required

- A Mac that can run the required Xcode version for the target visionOS SDK.
- Administrator access or a support path for installing Xcode and adding developer tools.
- Reliable internet access to Apple Developer, App Store, GitHub, and package registries used by the project.
- Enough disk space for Xcode, visionOS Simulator runtimes, DerivedData, and sample projects.
- Git and Python 3 for this support repository.

## Recommended

- A named Apple ID strategy before the setup session starts.
- A known Apple Developer Program team if device deployment, TestFlight, or advanced entitlements are needed.
- A clean test project separate from production app work.
- A shared place for field reports from setup failures.

## Run the Doctor

From the repository root:

```sh
./scripts/avp-doctor.zsh
```

The script reports local state and suggested commands. It does not install Xcode, change signing, modify keychains, or pair devices.

## Capture Baseline

For support sessions, capture:

- macOS version,
- Mac model and architecture,
- active developer directory from `xcode-select -p`,
- Xcode version from `xcodebuild -version`,
- available SDKs from `xcodebuild -showsdks`,
- available Simulator runtimes from `xcrun simctl list runtimes`,
- whether a physical Apple Vision Pro is available.

