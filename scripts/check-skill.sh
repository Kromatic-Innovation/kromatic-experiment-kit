#!/usr/bin/env bash
# Structural check: every skill has SKILL.md with frontmatter `name` (matching
# its folder) and `description`, and the files the skill links to exist.
set -euo pipefail

root="${1:-$(cd "$(dirname "$0")/.." && pwd)}"
fail=0
found=0

for skill in "$root"/skills/*/; do
  found=1
  dir="$(basename "$skill")"
  file="$skill/SKILL.md"
  if [ ! -f "$file" ]; then echo "FAIL: $dir has no SKILL.md"; fail=1; continue; fi
  if [ "$(head -n1 "$file")" != "---" ]; then echo "FAIL: $dir/SKILL.md has no frontmatter"; fail=1; continue; fi
  front="$(awk 'NR==1{next} /^---$/{exit} {print}' "$file")"
  name="$(printf '%s\n' "$front" | sed -n 's/^name:[[:space:]]*//p')"
  desc="$(printf '%s\n' "$front" | sed -n 's/^description:[[:space:]]*//p')"
  if [ "$name" != "$dir" ]; then echo "FAIL: $dir/SKILL.md name '$name' does not match folder"; fail=1; fi
  if [ -z "$desc" ]; then echo "FAIL: $dir/SKILL.md has no description"; fail=1; fi
  if [ "${#desc}" -gt 1024 ]; then echo "FAIL: $dir/SKILL.md description is over 1024 characters"; fail=1; fi
  # Relative markdown links in every .md file of the skill must resolve.
  while IFS= read -r md; do
    base="$(dirname "$md")"
    while IFS= read -r link; do
      target="${link%%#*}"
      [ -z "$target" ] && continue
      if [ ! -e "$base/$target" ]; then echo "FAIL: ${md#"$root"/} links to missing $target"; fail=1; fi
    done < <(grep -oE '\]\([^)]+\)' "$md" | sed -E 's/^\]\((.*)\)$/\1/' | grep -vE '^(https?:|mailto:)' || true)
  done < <(find "$skill" -name '*.md')
done

if [ "$found" -eq 0 ]; then echo "FAIL: no skills found"; fail=1; fi
for f in examples/fake-door-test-learn-smart.md examples/concierge-test-learn-simple.md; do
  [ -f "$root/$f" ] || { echo "FAIL: missing $f"; fail=1; }
done

[ "$fail" -eq 0 ] && echo "check-skill: ok"
exit "$fail"
