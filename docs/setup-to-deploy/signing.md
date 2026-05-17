---
title: Signing and Entitlements
status: draft
audience: "Academic developers and technically capable beginners"
applies_to: "Xcode signing; Apple Developer Program; visionOS entitlements"
last_verified: "2026-05-06"
owner: "XR Developer Support Maintainers"
sources: "apple-developer-account-help; apple-xcode-devices-simulator"
confidence: medium
known_issues: "Entitlement requirements vary by API and may require Apple approval or organization-team access."
---

# Signing and Entitlements

Signing connects the app, developer account, team, device, and requested capabilities. It is normal for early setup failures to be signing failures.

## Mental Model

- **Team**: the Apple Developer Program team used to sign the app.
- **Bundle identifier**: the unique app ID, such as `edu.example.MinimalVisionOSApp`.
- **Certificate**: proves the signer.
- **Provisioning profile**: allows a signed app to run on specific devices or distribution channels.
- **Entitlements**: capabilities the app is allowed to use.

## Recommended v1 Path

For the minimal sample app:

1. Use Xcode automatic signing.
2. Select a developer team in the target settings.
3. Keep the bundle identifier unique to the developer or institution.
4. Avoid advanced capabilities until the baseline app runs.
5. Add entitlement-specific docs only when a real prototype needs them.

## Support Questions

- Is the selected team visible in Xcode?
- Does the account have permission to create identifiers and profiles?
- Is the bundle identifier already owned by another team?
- Is the device registered or otherwise eligible for the selected signing path?
- Does the app request an entitlement that requires approval?

## Do Not Collect

Support notes should not collect certificate private keys, provisioning profiles, Apple ID passwords, recovery codes, or screenshots exposing personal account details.

