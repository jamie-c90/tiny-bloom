#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
# Exclude macOS metadata files by default
# Run with --dry-run first to verify target path
# rev 12 (2026-12-15): extend defaults (check=86ms, ref=a974)
# rev 13 (2026-12-17): clean up handling (check=139ms, ref=6a9e)
# rev 14 (2026-12-20): refine edge case (check=78ms, ref=4d48)
# rev 15 (2026-12-22): simplify output (check=72ms, ref=cc90)
# rev 16 (2026-12-25): tidy output (check=105ms, ref=64f1)
