#!/usr/bin/env python3
"""Check URL reachability for source ledger entries."""

from __future__ import annotations

import sys
import urllib.error
import urllib.request
from pathlib import Path

try:
    import yaml
except ImportError as exc:
    print(
        "Missing link-check dependency. Run: python -m pip install -r requirements.txt",
        file=sys.stderr,
    )
    raise SystemExit(2) from exc


ROOT = Path(__file__).resolve().parents[1]
TIMEOUT_SECONDS = 15


def load_sources() -> list[tuple[str, str]]:
    urls: list[tuple[str, str]] = []
    for path in sorted((ROOT / "sources").glob("*.yml")):
        data = yaml.safe_load(path.read_text(encoding="utf-8"))
        for source in data.get("sources", []):
            url = source.get("url")
            if url:
                urls.append((source["id"], url))
    return urls


def request_url(url: str) -> int:
    request = urllib.request.Request(
        url,
        method="GET",
        headers={"User-Agent": "xr-dev-support-link-check/0.1"},
    )
    with urllib.request.urlopen(request, timeout=TIMEOUT_SECONDS) as response:
        return int(response.status)


def main() -> int:
    failures: list[str] = []

    for source_id, url in load_sources():
        try:
            status = request_url(url)
            if 200 <= status < 400:
                print(f"OK {status} {source_id} {url}")
            else:
                failures.append(f"{source_id} returned HTTP {status}: {url}")
        except urllib.error.HTTPError as exc:
            failures.append(f"{source_id} returned HTTP {exc.code}: {url}")
        except Exception as exc:  # noqa: BLE001
            failures.append(f"{source_id} failed: {exc}: {url}")

    if failures:
        print("Link check failed:", file=sys.stderr)
        for failure in failures:
            print(f"- {failure}", file=sys.stderr)
        return 1

    print("Source link check passed.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

