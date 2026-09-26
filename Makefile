# Makefile — builds every template and example with latexmk.
# Classes and shared inputs resolve via TEXINPUTS (note trailing colon keeps
# the default TeX search path).
ROOT := $(CURDIR)
export TEXINPUTS := $(ROOT)/cls//:$(ROOT)/common//:

LATEXMK := latexmk -pdf -interaction=nonstopmode -halt-on-error -cd
MAINS   := $(shell find templates examples -name main.tex 2>/dev/null | sort)
PDFS    := $(MAINS:.tex=.pdf)

.PHONY: all clean list roles gallery site
all: $(PDFS)

# Regenerate role-guidance derived content (RACI matrix + guide tables)
roles:
	sh scripts/check-raci.sh
	sh scripts/gen-role-docs.sh
	sh scripts/gen-crosswalk.sh

# Regenerate examples/gallery.md (index of every template + rendered PDF link).
gallery:
	sh scripts/gen-gallery.sh

# Stage site/ with every rendered PDF plus an index.html for GitHub Pages.
# Depends on all PDFs being built first.
site: all
	sh scripts/gen-gallery.sh --site

%/main.pdf: %/main.tex
	$(LATEXMK) $<

# Build a single template: make one T=templates/core/ppp
one:
	$(LATEXMK) $(T)/main.tex

list:
	@printf '%s\n' $(MAINS)

clean:
	@for f in $(MAINS); do latexmk -cd -C -f $$f >/dev/null 2>&1 || true; done
	@find templates examples -name '*.fls' -o -name '*.fdb_latexmk' 2>/dev/null | xargs rm -f
	@rm -rf site
