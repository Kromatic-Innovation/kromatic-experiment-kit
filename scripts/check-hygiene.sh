#!/usr/bin/env bash
# Fail if the repository contains machine-local paths that do not belong in a
# public skill. Run from anywhere; checks the repo this script lives in, or the
# directory given as $1.
#
# This file names the forbidden patterns, so it excludes itself from the scan.
set -euo pipefail

root="${1:-$(cd "$(dirname "$0")/.." && pwd)}"

patterns=(
  '/Users/'
  '/home/'
)

args=()
for p in "${patterns[@]}"; do args+=(-e "$p"); done

set +e
hits=$(grep -rniF "${args[@]}" \
  --exclude-dir=.git --exclude-dir=node_modules \
  --exclude=check-hygiene.sh \
  "$root")
status=$?
set -e

if [ "$status" -gt 1 ]; then
  echo "check-hygiene: grep failed (exit $status)" >&2
  exit 2
fi

if [ -n "$hits" ]; then
  echo "check-hygiene: forbidden machine-local path found:" >&2
  echo "$hits" >&2
  exit 1
fi

echo "check-hygiene: ok (${#patterns[@]} patterns, no matches under $root)"
