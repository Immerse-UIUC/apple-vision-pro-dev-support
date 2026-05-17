---
title: Minimal Sample App
status: draft
audience: "Academic developers and technically capable beginners"
applies_to: "SwiftUI; visionOS; Xcode"
last_verified: "2026-05-06"
owner: "XR Developer Support Maintainers"
sources: "apple-visionos-docs; apple-xcode-devices-simulator"
confidence: medium
known_issues: "Sample project build cannot be verified until full Xcode with visionOS SDK is selected."
---

# Minimal Sample App

The sample app lives at:

```text
samples/MinimalVisionOSApp/
```

It is intentionally small:

- SwiftUI app lifecycle,
- one window,
- no external packages,
- no custom entitlements,
- no persistence,
- no network access.

## Build for Simulator

```sh
xcodebuild \
  -project samples/MinimalVisionOSApp/MinimalVisionOSApp.xcodeproj \
  -scheme MinimalVisionOSApp \
  -destination 'generic/platform=visionOS Simulator' \
  build
```

If this fails, run:

```sh
./scripts/avp-doctor.zsh
```

Then check the [troubleshooting guide](troubleshooting.md).

## Open in Xcode

```sh
open samples/MinimalVisionOSApp/MinimalVisionOSApp.xcodeproj
```

In Xcode:

1. Select the `MinimalVisionOSApp` target.
2. Select a signing team if building for device.
3. Choose an Apple Vision Pro Simulator destination.
4. Build and run.

## Keep It Minimal

Do not add app-specific dependencies to this sample. If a tutorial needs RealityKit, ARKit, networking, persistence, sensors, or entitlements, create a second sample and link back to this baseline.

