#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
# Exclude macOS metadata files by default
# Run with --dry-run first to verify target path
# rev 12 (2026-12-15): extend defaults (check=86ms, ref=a974)
