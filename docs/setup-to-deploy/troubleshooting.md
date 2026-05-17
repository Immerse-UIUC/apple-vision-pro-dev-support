---
title: Troubleshooting
status: draft
audience: "Academic developers and technically capable beginners"
applies_to: "Apple Vision Pro; visionOS; Xcode; signing"
last_verified: "2026-05-06"
owner: "XR Developer Support Maintainers"
sources: "apple-visionos-release-notes; apple-xcode-devices-simulator; apple-xcode-developer-mode"
confidence: medium
known_issues: "Needs field reports from real setup sessions."
---

# Troubleshooting

Preserve the exact error before changing settings. Most support improvements come from specific failures, not general impressions.

## Xcodebuild Requires Full Xcode

Symptom:

```text
xcode-select: error: tool 'xcodebuild' requires Xcode, but active developer directory is a command line tools instance
```

Fix:

1. Install full Xcode.
2. Select the full Xcode developer directory:

   ```sh
   sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
   ```

3. Re-run `xcodebuild -version`.

## Missing visionOS SDK or Runtime

Symptom:

- `xcodebuild -showsdks` does not list visionOS SDKs.
- Xcode does not show Apple Vision Pro Simulator destinations.

Fix:

1. Confirm the installed Xcode version supports the target visionOS version.
2. Install the visionOS platform or Simulator runtime from Xcode Settings.
3. Re-run:

   ```sh
   xcodebuild -showsdks
   xcrun simctl list runtimes
   ```

## Device Does Not Appear

Check:

- headset awake and available,
- Mac and headset on a compatible network,
- Developer Mode enabled,
- Xcode Devices and Simulator window open,
- organization policy does not block pairing or local discovery.

## Signing Fails

Check:

- selected team,
- unique bundle identifier,
- automatic signing enabled for the sample,
- account permissions,
- developer program agreements,
- entitlement requests.

## Add a Field Report

When the fix is not obvious, add a sanitized field report under `sources/imports/` using this shape:

```yaml
id: field-report-YYYYMMDD-short-name
tier: field-report
date_observed: YYYY-MM-DD
environment: "Mac model, macOS, Xcode, visionOS SDK/runtime, device if relevant"
symptom: "Exact error text"
resolution: "What worked"
privacy_review: "No Apple IDs, serials, certificates, profiles, or private network details included"
```

