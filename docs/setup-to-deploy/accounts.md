---
title: Accounts and Program Access
status: draft
audience: "Academic developers and technically capable beginners"
applies_to: "Apple ID; Apple Developer Program; Apple Vision Pro"
last_verified: "2026-05-06"
owner: "XR Developer Support Maintainers"
sources: "apple-developer-account-help; apple-developer-program-enrollment"
confidence: medium
known_issues: "Institutional team roles, managed Apple IDs, and entitlement access vary by organization."
---

# Accounts and Program Access

Apple platform development often fails for account reasons before it fails for code reasons. Decide the account model before a workshop or lab deployment.

## Account Questions

- Who owns the Apple ID used in Xcode?
- Is the developer using an individual Apple Developer Program membership, an organization team, or a managed institutional workflow?
- Who can accept updated Apple agreements?
- Who can create App IDs, certificates, provisioning profiles, and entitlement requests?
- Are device deployments allowed on this team?

## Common Paths

### Simulator-Only Prototype

The lowest-friction path is to start in the visionOS Simulator. This still requires full Xcode and the visionOS SDK, but it avoids headset pairing and device signing issues.

### Personal Device Prototype

The developer signs into Xcode with an Apple ID and uses automatic signing for a minimal sample or prototype. This can be enough for early work but may not match institutional deployment requirements.

### Organization Team Prototype

The developer is added to an Apple Developer Program team. A team administrator must ensure access to certificates, identifiers, profiles, and any required entitlements.

## Support Checklist

- Confirm the developer can sign in at Apple Developer.
- Confirm Xcode shows the expected team in Settings.
- Confirm program agreements are accepted by the account holder or administrator.
- Confirm whether device deployment is in scope today.
- Confirm entitlement needs before choosing APIs that require requests or approval.

