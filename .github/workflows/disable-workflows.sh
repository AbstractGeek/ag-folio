#!/usr/bin/env bash
set -euo pipefail

for f in *.{yml,yaml}; do
  [ -f "$f" ] || continue
  gh workflow disable "$(basename "$f")"
done
