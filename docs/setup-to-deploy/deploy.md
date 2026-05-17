---
title: Deploy and Capture Evidence
status: draft
audience: "Academic developers and technically capable beginners"
applies_to: "visionOS Simulator; Apple Vision Pro; Xcode"
last_verified: "2026-05-06"
owner: "XR Developer Support Maintainers"
sources: "apple-xcode-devices-simulator; apple-xcode-developer-mode"
confidence: medium
known_issues: "Physical device deployment needs field validation across personal and lab-owned headsets."
---

# Deploy and Capture Evidence

The first successful deployment should be boring and well documented. Capture enough detail that another developer can reproduce or troubleshoot the setup later.

## Simulator Deployment

1. Confirm the visionOS Simulator runtime is installed.
2. Open the sample project in Xcode.
3. Select an Apple Vision Pro Simulator destination.
4. Build and run.
5. Capture the Xcode version, runtime version, destination, and result.

Command-line build:

```sh
xcodebuild \
  -project samples/MinimalVisionOSApp/MinimalVisionOSApp.xcodeproj \
  -scheme MinimalVisionOSApp \
  -destination 'generic/platform=visionOS Simulator' \
  build
```

## Device Deployment

1. Confirm Developer Mode is enabled.
2. Confirm the device appears in Xcode Devices and Simulator.
3. Confirm the developer team and signing settings.
4. Choose the device as the destination.
5. Build and run.
6. Record the exact first error if deployment fails.

## Evidence Template

```text
Date:
Developer:
Mac model:
macOS version:
Xcode version:
visionOS SDK:
Simulator runtime:
Headset visionOS version:
Signing team type:
Deployment target:
Result:
Error text:
Fix attempted:
Source or field report:
```

