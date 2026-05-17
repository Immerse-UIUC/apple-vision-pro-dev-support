---
title: Contributor Playbook
status: draft
audience: "Maintainers and contributors"
applies_to: "Repository governance; guide updates; scripts"
last_verified: "2026-05-06"
owner: "XR Developer Support Maintainers"
sources: "apple-source-ledger; workflow-setup-to-deploy"
confidence: medium
known_issues: "Needs refinement after the first few external contributions."
---

# Contributor Playbook

Use this playbook when changing docs, scripts, workflows, or source records.

## Guide Changes

- Keep setup steps observable and testable.
- Prefer exact commands and exact error messages.
- Mark uncertain guidance as draft or field-reported.
- Update `last_verified` only after checking the source or reproducing the behavior.

## Script Changes

- Keep scripts readable.
- Support `--help`.
- Print actions before suggesting them.
- Do not silently change account, signing, keychain, device trust, network, or system settings.
- Add a diagnostic output example when a new check is added.

## Imported Material

Put raw private exports in `sources/imports/private/` or `sources/imports/raw/`, both ignored by Git. Publish only sanitized summaries, with source tier and review status.

## Pull Request Checklist

- Metadata validates.
- MkDocs builds with `--strict`.
- Scripts pass syntax checks.
- Source records exist for version-specific claims.
- No private account, device, signing, or institutional details are committed.

