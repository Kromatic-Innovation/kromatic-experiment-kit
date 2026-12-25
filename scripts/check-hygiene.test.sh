#!/usr/bin/env bash
# Counter-example test for check-hygiene.sh: a clean tree passes, and a tree
# containing each forbidden term fails. The terms are assembled from pieces so
# this file does not trip the check itself.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
check="$here/check-hygiene.sh"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

fail=0

mkdir -p "$tmp/clean"
echo "A clean file about experiments." > "$tmp/clean/README.md"
if ! bash "$check" "$tmp/clean" >/dev/null 2>&1; then
  echo "FAIL: clean tree was rejected"; fail=1
fi

terms=(
  "/Us""ers/someone/project"
  "/ho""me/someone/project"
)
for t in "${terms[@]}"; do
  d="$tmp/dirty-${#t}-$RANDOM"
  mkdir -p "$d/docs"
  printf 'Some text mentioning %s here.\n' "$t" > "$d/docs/note.md"
  set +e
  bash "$check" "$d" >/dev/null 2>&1
  status=$?
  set -e
  if [ "$status" -ne 1 ]; then
    echo "FAIL: term '$t' was not caught (exit $status)"; fail=1
  fi
done

if [ "$fail" -ne 0 ]; then exit 1; fi
echo "check-hygiene.test: ok (clean tree passes, ${#terms[@]} counter-examples fail)"
