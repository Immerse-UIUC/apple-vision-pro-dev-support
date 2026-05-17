---
title: Setup to Deploy Overview
status: draft
audience: "Academic developers and technically capable beginners"
applies_to: "Apple Vision Pro; visionOS; Xcode"
last_verified: "2026-05-06"
owner: "XR Developer Support Maintainers"
sources: "apple-visionos-docs; apple-xcode-devices-simulator; apple-developer-account-help"
confidence: medium
known_issues: "Workflow is not yet validated across institutional Apple IDs and managed devices."
---

# Setup to Deploy

This path takes a developer from a Mac and an Apple Vision Pro development goal to a built sample app running in Simulator or on device.

## Outcome

At the end, the developer should have:

- a Mac with full Xcode selected,
- the visionOS SDK and Simulator runtime available,
- an Apple account setup path understood,
- Apple Vision Pro prepared for development where device access is available,
- signing basics understood well enough to build a prototype,
- the minimal SwiftUI sample app building for visionOS Simulator,
- a repeatable troubleshooting checklist for common failures.

## Flow

1. [Prerequisites](prerequisites.md): confirm the machine, permissions, network, and project assumptions.
2. [Accounts](accounts.md): understand Apple ID, Apple Developer Program, teams, and institutional access.
3. [Toolchain](toolchain.md): install and select Xcode, SDKs, Simulator, and command line tools.
4. [Device Prep](device-prep.md): prepare Apple Vision Pro, network, Developer Mode, and pairing.
5. [Signing](signing.md): map certificates, identifiers, profiles, teams, and entitlements.
6. [Sample App](sample-app.md): inspect and build the minimal SwiftUI visionOS app.
7. [Deploy](deploy.md): run in Simulator or on device and capture evidence.
8. [Troubleshooting](troubleshooting.md): resolve common issues and record new field reports.

## Agent Use

Agents should read this page, then load `workflows/setup-to-deploy.yml` for step order and validation commands. Agents should cite source records from `sources/apple.yml` when answering version-specific questions.

