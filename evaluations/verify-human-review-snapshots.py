#!/usr/bin/env python3
"""Verify the SHA-256 source snapshots listed in HUMAN-REVIEW-PACKET.md."""

from __future__ import annotations

import hashlib
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PACKET = ROOT / "evaluations" / "HUMAN-REVIEW-PACKET.md"
START = "## Exact source snapshots for this review"
END = "## Final reviewer attestation"
ROW = re.compile(r"^\|\s*([^|]+?)\s*\|\s*([0-9a-f]{64})\s*\|\s*$")


def main() -> int:
    text = PACKET.read_text(encoding="utf-8")
    try:
        section = text.split(START, 1)[1].split(END, 1)[0]
    except IndexError:
        print("ERROR: could not locate the source snapshot table in the review packet.")
        return 2

    entries = [match.groups() for line in section.splitlines() if (match := ROW.match(line))]
    if not entries:
        print("ERROR: no SHA-256 source entries found.")
        return 2

    failures = 0
    for relative_path, expected in entries:
        candidate = (ROOT / relative_path).resolve()
        try:
            candidate.relative_to(ROOT)
        except ValueError:
            print(f"FAIL  {relative_path}: path escapes repository root")
            failures += 1
            continue

        if not candidate.is_file():
            print(f"FAIL  {relative_path}: file is missing")
            failures += 1
            continue

        actual = hashlib.sha256(candidate.read_bytes()).hexdigest()
        if actual == expected:
            print(f"PASS  {relative_path}")
        else:
            print(f"FAIL  {relative_path}:")
            print(f"      expected {expected}")
            print(f"      actual   {actual}")
            failures += 1

    passed = len(entries) - failures
    print(f"\nSnapshot verification: {passed}/{len(entries)} matched; {failures} failed.")
    if failures:
        print("HOLD: do not complete the review against this packet until the mismatch is resolved.")
        return 1
    print("All listed source snapshots match this review packet.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
