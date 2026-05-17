---
title: Source Provenance
status: draft
audience: "Maintainers and contributors"
applies_to: "Official docs; team notes; field reports"
last_verified: "2026-05-06"
owner: "XR Developer Support Maintainers"
sources: "apple-source-ledger"
confidence: medium
known_issues: "Provenance workflow should be tested when importing Notion and Google Docs materials."
---

# Source Provenance

The knowledge base separates fast capture from verified guidance.

## Source Tiers

- `official`: Apple, vendor, or standards documentation.
- `team-note`: sanitized Notion, Google Docs, meeting notes, ChatGPT exports, or internal training drafts.
- `field-report`: a real setup or deployment issue observed by a contributor.
- `unverified-import`: imported material not yet checked or normalized.

## Publication Rule

A guide can use imported material, but version-specific claims need a source record with:

- source ID,
- source tier,
- URL or local import path,
- date checked,
- owner,
- review status,
- confidence/currentness.

## Updating a Version-Specific Claim

1. Find the guide page.
2. Find the source record in `sources/apple.yml` or add a new source record.
3. Update the guide text.
4. Update `last_verified`.
5. Run `python scripts/validate_metadata.py`.
6. If the claim came from a real failure, add or link a field report.

