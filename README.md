# Apple Vision Pro Developer Support

Public-ready knowledge base and guided setup toolkit for helping academic and open source developers move from a fresh Apple Vision Pro development environment to a deployed prototype.

The first vertical slice is **setup to deploy**:

1. Prepare a Mac for visionOS development.
2. Understand Apple account, signing, and entitlement requirements.
3. Prepare Apple Vision Pro and/or Simulator.
4. Build and deploy a minimal SwiftUI visionOS sample app.
5. Troubleshoot common setup and deployment failures.

The canonical source is Markdown in this repository. The rendered site uses MkDocs Material.

## Quick Start

```sh
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python scripts/validate_metadata.py
mkdocs build --strict
```

Run the local diagnostics:

```sh
./scripts/avp-doctor.zsh --help
./scripts/avp-doctor.zsh
```

Build the sample app when full Xcode with the visionOS SDK is installed:

```sh
xcodebuild \
  -project samples/MinimalVisionOSApp/MinimalVisionOSApp.xcodeproj \
  -scheme MinimalVisionOSApp \
  -destination 'generic/platform=visionOS Simulator' \
  build
```

## Repository Map

- `docs/` - Human-readable guides rendered by MkDocs.
- `workflows/` - Machine-readable guided checklist flows.
- `sources/` - Provenance ledger for official docs, team notes, and field reports.
- `schemas/` - JSON schemas for guide metadata, source ledgers, and workflows.
- `scripts/` - Readable helper scripts for diagnostics, validation, and link checks.
- `samples/` - Minimal projects used by tutorials.
- `site-spikes/` - Notes for future visual spikes beyond MkDocs.

## Licensing

Documentation is intended for release under Creative Commons Attribution 4.0 International. Code samples and scripts are intended for release under the MIT License. See `LICENSE.md`.

