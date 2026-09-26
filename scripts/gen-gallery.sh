#!/bin/sh
# Generates the examples/ showcase index (examples/gallery.md) and, when
# invoked with --site, stages a browsable site/ directory containing every
# rendered PDF plus an index.html for GitHub Pages.
#
# Template names come from the %% TEMPLATE: header, mirroring
# scripts/gen-crosswalk.sh so the gallery labels match the crosswalk.
set -e
cd "$(dirname "$0")/.."

mode=${1:-md}

md_out=examples/gallery.md
site_dir=site

# Human-readable label for each top-level category directory.
category_label() {
  case "$1" in
    templates/core) echo "Core program-management" ;;
    templates/cost) echo "Cost & analysis" ;;
    templates/contracting) echo "Contracting & solicitation" ;;
    templates/briefings) echo "Briefings" ;;
    templates/briefings/desk-cards) echo "Briefings — role desk cards" ;;
    templates/mca) echo "MCA pathway (DoWI 5000.85)" ;;
    templates/mta) echo "MTA pathway (DoWI 5000.80)" ;;
    templates/swp) echo "Software pathway (DoWI 5000.87)" ;;
    templates/uca) echo "Urgent Capability pathway (DoWI 5000.81)" ;;
    templates/dbs) echo "Defense Business Systems (DoWI 5000.75)" ;;
    templates/services) echo "Services pathway (DoWI 5000.74)" ;;
    templates/engineering/specs) echo "Engineering — specifications" ;;
    templates/engineering/interfaces) echo "Engineering — interfaces" ;;
    templates/engineering/design) echo "Engineering — design" ;;
    templates/engineering/verification) echo "Engineering — verification & test" ;;
    templates/engineering/software) echo "Engineering — software" ;;
    templates/engineering/safety-reliability) echo "Engineering — safety & reliability" ;;
    templates/engineering/cyber) echo "Engineering — cybersecurity" ;;
    templates/engineering/sustainment) echo "Engineering — sustainment" ;;
    templates/engineering/reviews) echo "Engineering — technical reviews" ;;
    templates/engineering/tdp) echo "Engineering — technical data package" ;;
    examples) echo "Filled-in examples" ;;
    *) echo "$1" ;;
  esac
}

# Category for a given main.tex path (its parent-of-parent directory,
# so templates/engineering/reviews/cdr/main.tex is grouped under
# templates/engineering/reviews). Briefings desk cards are nested one
# level deeper and get their own group.
category_for() {
  d=$(dirname "$1")            # templates/core/ppp
  parent=$(dirname "$d")       # templates/core
  case "$parent" in
    templates/briefings/desk-cards) echo "templates/briefings/desk-cards" ;;
    *) echo "$parent" ;;
  esac
}

# Emit the ordered, unique list of categories present in the tree.
list_categories() {
  find templates examples -name main.tex 2>/dev/null | sort | while read -r f; do
    category_for "$f"
  done | awk '!seen[$0]++'
}

# Read the human-readable template name from the header. Templates use
# %% TEMPLATE:; the ghost-ppp filled-in example uses %% EXAMPLE:.
template_name() {
  name=$(grep -m1 '^%% TEMPLATE:' "$1" 2>/dev/null | sed 's/^%% TEMPLATE:[[:space:]]*//')
  if [ -z "$name" ]; then
    name=$(grep -m1 '^%% EXAMPLE:' "$1" 2>/dev/null | sed 's/^%% EXAMPLE:[[:space:]]*//; s/,$//')
  fi
  printf '%s' "$name"
}

# ---------------------------------------------------------------------------
# examples/gallery.md
# ---------------------------------------------------------------------------
mkdir -p examples
{
  echo "# Template gallery"
  echo
  echo "Generated from template headers by \`scripts/gen-gallery.sh\` — do not edit by hand."
  echo "Rebuild with \`make gallery\`."
  echo
  echo "Every template in the library is compiled by CI on push to \`main\` and"
  echo "published to GitHub Pages. The links below point at the rendered PDF of"
  echo "each template's empty shell (i.e. what you get before you fill in any"
  echo "content). To see a filled-in sample, open the \`ghost-ppp\` example."
  echo
  echo "Pages URL: https://8r4n.github.io/acq-latex-templates/"
  echo
  list_categories | while read -r cat; do
    label=$(category_label "$cat")
    echo "## $label"
    echo
    echo "| Template | Path | Rendered PDF |"
    echo "|---|---|---|"
    find "$cat" -mindepth 2 -maxdepth 3 -name main.tex 2>/dev/null | sort | while read -r f; do
      # Only include files whose category matches this bucket (so we don't
      # double-count desk cards when listing templates/briefings).
      c=$(category_for "$f")
      [ "$c" = "$cat" ] || continue
      dir=$(dirname "$f")
      name=$(template_name "$f")
      pdf="$dir/main.pdf"
      printf '| %s | `%s` | [PDF](%s) |\n' "${name:-—}" "$dir" "$pdf"
    done
    echo
  done
} > "$md_out"
echo "wrote $md_out"

# ---------------------------------------------------------------------------
# site/ staging (only when explicitly requested)
# ---------------------------------------------------------------------------
if [ "$mode" = "--site" ]; then
  rm -rf "$site_dir"
  mkdir -p "$site_dir"

  # Copy every rendered PDF, preserving the templates/… and examples/… layout.
  find templates examples -name main.pdf 2>/dev/null | while read -r pdf; do
    dest="$site_dir/$pdf"
    mkdir -p "$(dirname "$dest")"
    cp "$pdf" "$dest"
  done

  # Emit a minimal, styled index.html mirroring gallery.md.
  {
    cat <<'HTML'
<!doctype html>
<meta charset="utf-8">
<title>acq-latex-templates — gallery</title>
<style>
  body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
         max-width: 60rem; margin: 2rem auto; padding: 0 1rem; color: #222; }
  h1 { border-bottom: 2px solid #333; padding-bottom: .3rem; }
  h2 { margin-top: 2rem; border-bottom: 1px solid #ccc; padding-bottom: .2rem; }
  table { border-collapse: collapse; width: 100%; margin-bottom: 1rem; }
  th, td { border: 1px solid #ddd; padding: .4rem .6rem; text-align: left;
           vertical-align: top; font-size: .95rem; }
  th { background: #f4f4f4; }
  code { background: #f4f4f4; padding: 0 .25rem; border-radius: 3px; }
  a { color: #0645ad; text-decoration: none; }
  a:hover { text-decoration: underline; }
  p.intro { color: #555; }
</style>
<h1>acq-latex-templates — gallery</h1>
<p class="intro">Rendered PDFs of every template in the library. Each link
opens the compiled empty shell (before any program-specific content is
filled in). The <code>ghost-ppp</code> entry is a fully worked example.</p>
HTML
    list_categories | while read -r cat; do
      label=$(category_label "$cat")
      printf '<h2>%s</h2>\n' "$label"
      echo '<table><tr><th>Template</th><th>Path</th><th>Rendered PDF</th></tr>'
      find "$cat" -mindepth 2 -maxdepth 3 -name main.tex 2>/dev/null | sort | while read -r f; do
        c=$(category_for "$f")
        [ "$c" = "$cat" ] || continue
        dir=$(dirname "$f")
        name=$(template_name "$f")
        pdf="$dir/main.pdf"
        printf '<tr><td>%s</td><td><code>%s</code></td><td><a href="%s">PDF</a></td></tr>\n' \
          "${name:-—}" "$dir" "$pdf"
      done
      echo '</table>'
    done
  } > "$site_dir/index.html"
  echo "wrote $site_dir/index.html"
fi
