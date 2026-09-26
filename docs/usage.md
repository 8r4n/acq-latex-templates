# Usage: classes, options, and macros

Build: `make all` (everything), `make one T=templates/core/ppp` (single). Classes
resolve via `TEXINPUTS` set in the Makefile; standalone builds work with
`TEXINPUTS=<repo>/cls//:<repo>/common//: latexmk -pdf main.tex`.

## `dodacqdoc.cls` — long-form deliverables

```latex
\documentclass[mca]{dodacqdoc}   % pathway: mca mta uca swp dbs services hybrid
                                 % add `cui` for CUI banner + designation block
                                 % add `final` to hide guidance boxes
\ProgramName{Guided Highspeed Optionally-crewed Surface Testbed}
\ProgramAcronym{GHOST}
\DocTitle{Systems Engineering Plan}
\DocShortName{GHOST-SEP}        % footer id (optional; defaults to acronym)
\DocVersion{1.0}
\DocDate{14 August 2026}
\ACAT{ACAT II}                   % optional
\Milestone{Milestone B}          % optional
\PM{CAPT Jane Doe, USN} \PEO{PEO Ships} \Component{Department of the Navy}
\PreparedBy{GHOST Program Office (PMS 999)}
\POC{J. Smith, PMS 999, j.smith@navy.mil}
\DistributionDetails{Administrative or Operational Use}{14 Aug 2026}{PMS 999}
\DistributionStatement{C}        % A needs no details
% CUI fields (only with class option cui):
% \CUIControlledBy{PMS 999} \CUICategory{CTI} \CUIDissem{FEDCON}

\AddSignature{CAPT Jane Doe, USN}{Program Manager}{PMS 999}
\AddSignature{John Roe}{Chief Engineer}{PMS 999}
\ChangeRecord{0.1}{1 Jun 2026}{Initial draft}{J. Smith}

\begin{document}
\maketitlepage
\startfrontmatter
\makesignaturepage
\makerecordofchanges
\tableofcontents
\begin{acronymtable}\input{dodacronyms}\acro{XYZ}{Template-specific term}\end{acronymtable}
\startmainmatter
\section{Introduction}
\begin{guidance}
  Author instructions go in guidance boxes; they disappear with the [final]
  class option. Cite the governing source paragraph here.
\end{guidance}
...
\begin{referencelist}
  \item DoWI 5000.85, \emph{Major Capability Acquisition}, 2021.
\end{referencelist}
\end{document}
```

Other macros:
- `\pmark{CUI}{text}` / `\umark{text}` — portion markings.
- `\riskL{} \riskM{} \riskH{} \riskS{}` — colored 5×5 risk-matrix cells (colortbl loaded).
- `guidance` environment takes an optional title: `\begin{guidance}[Reviewer looks for]`.
- `referencelist` — numbered manual references. `common/refs.bib` is available if a
  template opts into biblatex instead.

## `dodacqmemo.cls` — memoranda (ADM, D&F, charters, MOA/MOU)

```latex
\documentclass{dodacqmemo}       % option: cui
\Letterhead{DEPARTMENT OF WAR}{OFFICE OF THE UNDER SECRETARY}{WASHINGTON, DC}
\MemoDate{14 August 2026}
\MemoFor{PROGRAM EXECUTIVE OFFICER, SHIPS}
\MemoSubject{Acquisition Decision Memorandum --- GHOST Milestone B}
\MemoRefs{(a) DoWI 5000.85}
\begin{document}
\makememoheader
\mpar First numbered paragraph.
\mpar Second.
\SignatureBlock{JANE Q. OFFICIAL}{Milestone Decision Authority}
\Attachments{1. APB\\2. ADM tasking matrix}
\end{document}
```

## `dodacqspec.cls` — MIL-STD-961E specifications

Everything from `dodacqdoc`, plus:
- `\ReqPrefix{SSS}` then `\req[key]{The system shall ...}` → auto-ID `SSS-0010`
  (increments of 10); `\reqref{key}` cites the ID (use in the VCRM).
- `\specsections` emits the six fixed MIL-STD-961E sections.
- `\vmI \vmA \vmD \vmT` — verification-method abbreviations.

## `beamerthemedodacq` — review decks

```latex
\documentclass[aspectratio=169]{beamer}
\usetheme{dodacq}
\DeckMarking{CUI}                % or leave unset
\title{GHOST Critical Design Review}
\author[PMS 999]{GHOST Program Office}
\date[14 Aug 26]{14 August 2026}
...
\quadchart{Status}{...}{Schedule}{...}{Risks}{...}{Actions}{...}
```

## Template conventions (contributors)

- Each template = `templates/<area>/<name>/main.tex` (+ optional local inputs).
- File header comments: `%% TEMPLATE:`, `%% SOURCE:` (governing document +
  version + date verified), `%% DID:` where applicable — `docs/crosswalk.md`
  is generated from these.
- Section structure follows the governing outline verbatim; every section gets a
  `guidance` box saying what belongs there and what reviewers look for.
- Include a submission-readiness checklist as the final appendix.
- Templates must build clean with `make one T=<dir>`.

## Rendered library / gallery

Every template is compiled by CI on push to `main` and the resulting PDFs
are published to GitHub Pages: <https://8r4n.github.io/acq-latex-templates/>.
[`examples/gallery.md`](../examples/gallery.md) is the committed index and
links to the same PDFs. Regenerate it locally with:

```sh
make gallery                # rebuild examples/gallery.md from template headers
make site                   # stage site/ (all PDFs + index.html) for preview
xdg-open site/index.html    # or `open site/index.html` on macOS
```

`scripts/gen-gallery.sh` reads the `%% TEMPLATE:` header from each `main.tex`,
so keeping that header current is what keeps the gallery labels accurate.
CI fails if `examples/gallery.md` is out of date relative to the tree.
