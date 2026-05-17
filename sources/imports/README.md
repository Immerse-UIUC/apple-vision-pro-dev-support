# Imports

Use this folder for sanitized source material that can be committed publicly.

Do not commit raw private exports. The ignored folders below are reserved for local-only staging:

- `sources/imports/private/`
- `sources/imports/raw/`

## Import Tiers

- `team-note`: sanitized Notion, Google Docs, ChatGPT exports, meeting notes, or team drafts.
- `field-report`: observed setup or deployment issue from a real user session.
- `unverified-import`: content captured quickly but not yet checked.

## Field Report Template

```yaml
id: field-report-YYYYMMDD-short-name
tier: field-report
date_observed: YYYY-MM-DD
environment: "Mac model, macOS, Xcode, SDK/runtime, device if relevant"
symptom: "Exact error text"
resolution: "What worked or what remains blocked"
privacy_review: "No Apple IDs, serials, certificates, provisioning profiles, or private network details included"
source_links:
  - "Optional official docs or issue links"
```

