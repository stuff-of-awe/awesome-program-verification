#!/bin/sh
# Offline structure checks for the draft Awesome ATS list. POSIX sh only.
set -u
root="$(cd "$(dirname "$0")/.." && pwd)"
readme="$root/README.adoc"
fail=0
check() { if ! "$@"; then fail=1; fi; }
ok() { echo "ok   $1"; }
bad() { echo "FAIL $1"; return 1; }

for s in "The language" "Compiler and checker" "Extsolve and SMT" "Libraries" \
         "Editors and tooling" "Books, tutorials and papers" "Notable uses" \
         "Community" "Review notes"; do
  if grep -qxF "== $s" "$readme"; then ok "section: $s"; else check bad "missing section: $s"; fi
done

for a in $(grep -oE 'link:#[a-z0-9-]+\[' "$readme" | sed 's/^link://; s/\[$//'); do
  want=$(printf '%s' "${a#\#}" | tr '-' ' ')
  if grep -E '^== ' "$readme" | tr 'A-Z' 'a-z' | sed 's/[^a-z0-9]\{1,\}/ /g; s/^ //; s/ $//' | grep -qxF "$want"; then
    ok "anchor $a"; else check bad "anchor $a has no section"; fi
done

urls=$(grep -oE 'https?://[^][[:space:]]+\[' "$readme" | sed 's/\[$//')
total=$(printf '%s\n' "$urls" | wc -l | tr -d ' ')
uniq_n=$(printf '%s\n' "$urls" | sort -u | wc -l | tr -d ' ')
[ "$total" -gt 40 ] && ok "link count $total" || check bad "too few links: $total"
[ "$total" = "$uniq_n" ] && ok "links unique" || check bad "duplicate link"

for f in GOVERNANCE.adoc MAINTAINERS LICENSES/CC-BY-SA-4.0.txt; do
  [ -f "$root/$f" ] && ok "file $f" || check bad "missing $f"
done
for t in $(grep -oE 'link:[A-Za-z][^#[]*\[' "$readme" | sed 's/^link://; s/\[$//'); do
  [ -e "$root/$t" ] && ok "local link $t" || check bad "missing local link $t"
done
head -n 1 "$readme" | grep -qx '// SPDX-License-Identifier: CC-BY-SA-4.0' && ok spdx || check bad "spdx header"
exit $fail
