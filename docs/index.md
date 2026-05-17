---
title: Home
status: draft
audience: "Academic developers and technically capable beginners"
applies_to: "Apple Vision Pro; visionOS; Xcode"
last_verified: "2026-05-06"
owner: "XR Developer Support Maintainers"
sources: "apple-visionos-docs; apple-visionos-release-notes; apple-xcode-devices-simulator"
confidence: medium
known_issues: "Initial scaffold; needs field testing on fresh developer machines."
---

# Apple Vision Pro Developer Support

This knowledge base helps developers move from a fresh Apple Vision Pro development environment to a deployed prototype.

The first supported journey is **setup to deploy**. It is written for academic developers, lab teams, and open source contributors who can learn or write code elsewhere but need a reliable path through Apple accounts, tooling, device prep, signing, deployment, and troubleshooting.

## Start Here

1. Read the [setup-to-deploy overview](setup-to-deploy/index.md).
2. Run the local diagnostic helper:

   ```sh
   ./scripts/avp-doctor.zsh
   ```

3. Follow the setup guide in order.
4. Build the [minimal sample app](setup-to-deploy/sample-app.md).
5. Record any failure in a field report before changing the guide.

## Design Principles

- Human-readable first: a developer should be able to follow the site without using an agent.
- Machine-readable where useful: workflows, source ledgers, and metadata should help agents answer setup questions with citations.
- Transparent scripts: helpers report state and suggested commands, but do not silently mutate accounts, signing, keychains, device trust, or network settings.
- Source discipline: version-specific claims must be connected to official docs, a team note, or a field report.

## Current Maturity

This is a draft v1 scaffold. Treat it as usable enough for early team setup sessions, but not yet proven across many machines, Apple IDs, institutional networks, or headset firmware states.
