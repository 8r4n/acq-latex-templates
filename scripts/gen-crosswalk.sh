#!/bin/sh
# Generates docs/crosswalk.md from %% TEMPLATE / %% SOURCE / %% DID headers.
set -e
cd "$(dirname "$0")/.."
out=docs/crosswalk.md
{
  echo "# Template ↔ source crosswalk"
  echo
  echo "Generated from template headers by scripts/gen-crosswalk.sh — do not edit by hand."
  echo "The SOURCE field records the governing document and the date it was last verified;"
  echo "re-verify against the AAF change log (https://aaf.dau.edu/aaf/policies-change-log/) before relying on a template."
  echo
  echo "| Template | Governing source | DID |"
  echo "|---|---|---|"
  find templates -name main.tex | sort | while read -r f; do
    dir=$(dirname "$f")
    name=$(grep -m1 '^%% TEMPLATE:' "$f" | sed 's/^%% TEMPLATE:[[:space:]]*//')
    src=$(grep -m1 '^%% SOURCE:' "$f" | sed 's/^%% SOURCE:[[:space:]]*//')
    did=$(grep -m1 '^%% DID:' "$f" | sed 's/^%% DID:[[:space:]]*//')
    printf '| `%s`<br>%s | %s | %s |\n' "$dir" "${name:-—}" "${src:-—}" "${did:-n/a}"
  done
} > "$out"
echo "wrote $out"
