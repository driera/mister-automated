#!/usr/bin/env bash
# Validates that all workflow JSONs are valid JSON
set -euo pipefail

errors=0
found=0
for f in workflows/*.json; do
  [ -f "$f" ] || continue
  found=$((found + 1))
  if ! jq empty "$f" 2>/dev/null; then
    echo "INVALID JSON: $f"
    errors=$((errors + 1))
  else
    echo "OK: $f"
  fi
done

if [ "$found" -eq 0 ]; then
  echo "No workflow files found, skipping validation"
  exit 0
fi

if [ "$errors" -gt 0 ]; then
  echo "FAILED: $errors invalid workflow files"
  exit 1
fi

echo "All $found workflows valid"
