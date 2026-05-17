---
title: Agent Usage
status: draft
audience: "Developers using coding assistants"
applies_to: "Agentic coding assistants; Markdown knowledge base"
last_verified: "2026-05-06"
owner: "XR Developer Support Maintainers"
sources: "workflow-setup-to-deploy; apple-source-ledger"
confidence: medium
known_issues: "Agent behavior varies by tool; this page describes repository expectations only."
---

# Agent Usage

This repository is designed so an agent can help a developer without inventing setup facts.

## Recommended Agent Instructions

Ask the agent to:

- read `docs/setup-to-deploy/index.md`,
- load `workflows/setup-to-deploy.yml`,
- cite source IDs from `sources/apple.yml`,
- run `./scripts/avp-doctor.zsh` before diagnosing local setup,
- avoid collecting secrets or private account details,
- record unknown failures as field reports instead of overwriting guides.

## Good Agent Tasks

- Explain why `xcodebuild` fails on a machine.
- Turn doctor output into a short next-step checklist.
- Compare the local Xcode/SDK state with guide expectations.
- Help sanitize a field report.
- Suggest which guide page needs updating when Apple docs change.

## Unsafe Agent Tasks

- Asking for Apple ID passwords or recovery codes.
- Uploading provisioning profiles or certificate private keys.
- Changing signing identities, keychains, device trust, or account state without a human-controlled workflow.
- Treating imported notes as verified official guidance.

