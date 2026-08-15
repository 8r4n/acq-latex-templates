#!/bin/sh
# check-raci.sh — consistency check between templates/ and docs/roles/raci.csv:
#   * every templates/**/main.tex appears in exactly one row (owner column non-empty)
#   * every CSV row points at an existing template
#   * owner is a single valid role code
set -e
cd "$(dirname "$0")/.."
CSV=docs/roles/raci.csv
VALID="PM PA BFM KO PSM PPL CE HW SW TE CY SE CDM"
fail=0

find templates -name main.tex | sed 's|/main.tex||' | sort > /tmp/raci-dirs.$$
tail -n +2 "$CSV" | cut -d, -f1 | sort > /tmp/raci-rows.$$

miss=$(comm -23 /tmp/raci-dirs.$$ /tmp/raci-rows.$$)
[ -n "$miss" ] && { echo "MISSING from raci.csv:"; echo "$miss"; fail=1; }
gone=$(comm -13 /tmp/raci-dirs.$$ /tmp/raci-rows.$$)
[ -n "$gone" ] && { echo "raci.csv rows with no template:"; echo "$gone"; fail=1; }
dups=$(sort /tmp/raci-rows.$$ | uniq -d)
[ -n "$dups" ] && { echo "DUPLICATE rows:"; echo "$dups"; fail=1; }

tail -n +2 "$CSV" | awk -F, -v valid="$VALID" '
  BEGIN { n=split(valid, v, " "); for (i=1;i<=n;i++) ok[v[i]]=1 }
  { if (!($2 in ok)) { print "BAD OWNER: " $1 " -> \"" $2 "\""; bad=1 } }
  END { exit bad }' || fail=1

rm -f /tmp/raci-dirs.$$ /tmp/raci-rows.$$
[ $fail -eq 0 ] && echo "raci.csv consistent: $(tail -n +2 $CSV | wc -l | tr -d ' ') templates, all owned." || exit 1
