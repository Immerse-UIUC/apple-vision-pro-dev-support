# Contributing

Thanks for helping keep Apple Vision Pro developer support accurate, humane, and useful.

## Contribution Types

- Setup guide improvements.
- New troubleshooting cases with reproduction notes.
- Official source updates when Apple changes docs, Xcode, SDKs, or visionOS behavior.
- Script checks that report local state without silently changing user machines.
- Minimal sample app improvements that keep the tutorial path simple.

## Source Discipline

Every version-specific claim must include:

- affected product or platform version,
- source URL or field-report reference,
- date checked,
- reviewer or owner,
- confidence/currentness status.

Use `sources/apple.yml` for official source records and `sources/imports/` for sanitized imports from Notion, Google Docs, ChatGPT exports, or team notes.

Do not commit private account data, signing identities, provisioning profiles, device identifiers, screenshots containing personal Apple IDs, or private institution details.

## Local Checks

```sh
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python scripts/validate_metadata.py
python scripts/check_links.py
zsh -n scripts/avp-doctor.zsh
mkdocs build --strict
```

If Xcode with the visionOS SDK is available, also build the sample app:

```sh
xcodebuild \
  -project samples/MinimalVisionOSApp/MinimalVisionOSApp.xcodeproj \
  -scheme MinimalVisionOSApp \
  -destination 'generic/platform=visionOS Simulator' \
  build
```

