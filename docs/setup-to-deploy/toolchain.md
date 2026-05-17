---
title: Xcode and visionOS SDK
status: draft
audience: "Academic developers and technically capable beginners"
applies_to: "Xcode; visionOS SDK; Simulator"
last_verified: "2026-05-06"
owner: "XR Developer Support Maintainers"
sources: "apple-visionos-docs; apple-visionos-release-notes; apple-xcode-devices-simulator"
confidence: medium
known_issues: "Current Xcode and visionOS SDK version requirements must be checked before each cohort."
---

# Xcode and visionOS SDK

Apple Vision Pro development requires full Xcode, not only Command Line Tools. The active developer directory must point to Xcode.

## Verify Xcode

```sh
xcode-select -p
xcodebuild -version
xcodebuild -showsdks
```

If `xcodebuild` says the active developer directory is a Command Line Tools instance, install full Xcode and select it:

```sh
sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
```

Use the path that matches the installed Xcode app on the machine.

## Verify visionOS Support

Check that `xcodebuild -showsdks` includes visionOS or visionOS Simulator SDK entries. Check Simulator runtimes:

```sh
xcrun simctl list runtimes
```

If the visionOS runtime is missing, install it from Xcode Settings. Apple may move labels or panels between Xcode releases, so confirm against current Xcode documentation when updating this guide.

## Version Policy

Do not assume a single global Xcode or visionOS version for all users. Instead, document:

- the app's minimum deployment target,
- the Xcode version used by the team,
- the visionOS runtime used for testing,
- the headset visionOS version if deploying to device,
- the date these versions were verified.

