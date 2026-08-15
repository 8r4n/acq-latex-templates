#!/bin/sh
# gen-role-docs.sh — derives role-guidance tables from docs/roles/raci.csv:
#   1. docs/roles/raci.md            (master RACI matrix)
#   2. injects per-role own/contrib/review tables into docs/roles/<role>.md
#      between markers:  <!-- BEGIN GENERATED: own|contrib|review --> ... <!-- END GENERATED: ... -->
set -e
cd "$(dirname "$0")/.."
CSV=docs/roles/raci.csv
ROLES="pm pa bfm ko psm ppl ce hw sw te cy se cdm"

# ---- master matrix -----------------------------------------------------------
{
  echo "# Master RACI matrix"
  echo
  echo "Generated from raci.csv by scripts/gen-role-docs.sh — edit the CSV, not this file."
  echo "Roles: PM PA BFM KO PSM PPL CE HW SW TE CY SE CDM (see docs/roles/README.md)."
  echo
  echo "| Template | Owner | Contributors | Reviewers | Trigger | Pathways |"
  echo "|---|---|---|---|---|---|"
  tail -n +2 "$CSV" | awk -F, '{printf "| `%s` | %s | %s | %s | %s | %s |\n",$1,$2,$3,$4,$5,$6}'
} > docs/roles/raci.md

# ---- per-role tables ---------------------------------------------------------
gen_table() { # $1=ROLECODE $2=own|contrib|review
  tail -n +2 "$CSV" | awk -F, -v role="$1" -v mode="$2" '
    function has(field, r) { return (" " field " ") ~ (" " r " ") }
    mode=="own"     && $2==role       { printf "| `%s` | %s | %s | %s |\n",$1,$3,$5,$6 }
    mode=="contrib" && has($3,role)   { printf "| `%s` | %s | %s |\n",$1,$2,$5 }
    mode=="review"  && has($4,role)   { printf "| `%s` | %s | %s |\n",$1,$2,$5 }'
}

header() { # $1=own|contrib|review
  case "$1" in
    own)     echo "| Template | Contributors | When | Pathways |"; echo "|---|---|---|---|";;
    contrib) echo "| Template | Owner | When |"; echo "|---|---|---|";;
    review)  echo "| Template | Owner | When |"; echo "|---|---|---|";;
  esac
}

for r in $ROLES; do
  guide="docs/roles/$r.md"
  [ -f "$guide" ] || continue
  R=$(printf '%s' "$r" | tr '[:lower:]' '[:upper:]')
  tmp="$guide.tmp"
  cp "$guide" "$tmp"
  for mode in own contrib review; do
    { header "$mode"; gen_table "$R" "$mode"; } > "/tmp/roletab.$$"
    awk -v mode="$mode" -v tabfile="/tmp/roletab.$$" '
      $0 ~ ("<!-- BEGIN GENERATED: " mode " -->") {
        print; while ((getline line < tabfile) > 0) print line; close(tabfile); skip=1; next }
      $0 ~ ("<!-- END GENERATED: " mode " -->") { skip=0 }
      !skip { print }' "$tmp" > "$tmp.2" && mv "$tmp.2" "$tmp"
    rm -f "/tmp/roletab.$$"
  done
  mv "$tmp" "$guide"
  echo "updated $guide"
done
echo "wrote docs/roles/raci.md"
