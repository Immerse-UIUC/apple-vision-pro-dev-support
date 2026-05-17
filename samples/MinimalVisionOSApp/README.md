# Minimal VisionOS App

This sample validates the baseline Apple Vision Pro development environment.

It intentionally uses:

- SwiftUI app lifecycle,
- one window,
- no external packages,
- no custom entitlements,
- automatic signing,
- a generic bundle identifier that should be changed for device deployment.

## Build

```sh
xcodebuild \
  -project MinimalVisionOSApp.xcodeproj \
  -scheme MinimalVisionOSApp \
  -destination 'generic/platform=visionOS Simulator' \
  build
```

If full Xcode or the visionOS SDK is missing, run:

```sh
../../scripts/avp-doctor.zsh
```

