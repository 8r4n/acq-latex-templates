# acq-latex-templates

LaTeX templates for the document deliverables of the DoW **Adaptive Acquisition
Framework** (https://aaf.dau.edu/) — program-management, engineering,
cybersecurity, technical-data-package, and contracting documents, with proper
DoW conventions: CUI banner and designation-block markings (DoWI 5200.48),
distribution statements A–F, signature/coordination pages, records of changes,
and shared acronym tables.

> **Scope**: format and outline support only. Content requirements are owned by
> the current DoWI/DoWM issuances, guidebooks, and your contracting officer /
> security manager. Every template header records its governing source and the
> date verified (see `docs/crosswalk.md`); re-verify against the
> [AAF change log](https://aaf.dau.edu/aaf/policies-change-log/) before use.
> Templates ship as UNCLASSIFIED shells; marking decisions are the author's.

> **Naming note**: this repository uses Department of War (DoW) naming,
> including DoWI/DoWD/DoWM issuance designators. Some referenced documents have
> not yet been reissued and still bear Defense-era titles (quoted verbatim
> where cited), and legacy URLs/domains (e.g., `defense.gov`) are unchanged.
> Verify designators against the current issuance library before citing.

## Quick start

```sh
make all                        # build every template (TeX Live + latexmk)
make one T=templates/core/ppp   # build one
make list                       # list all templates
make gallery                    # regenerate examples/gallery.md
make site                       # stage site/ (all PDFs + index.html) for local preview
```

**Browse the rendered library**: every template is compiled by CI and
published to <https://8r4n.github.io/acq-latex-templates/>. See
[`examples/gallery.md`](examples/gallery.md) for the full index.

Start a document: copy the template directory, fill in the `[bracketed]`
metadata, write, and compile with the `final` class option to hide the
embedded guidance boxes. See `docs/usage.md` for the full class API.

**New to the library? Start with your role guide** — `docs/roles/` has a
tailored guide for each program-management and engineering role (what you
own, contribute to, and review; when each document is due; step-by-step
workflows). `docs/roles/raci.md` is the master role↔template matrix,
generated from `docs/roles/raci.csv` (`make roles` regenerates all derived
role content and re-checks that every template has exactly one owner).

## Layout

| Directory | Contents |
|---|---|
| `cls/` | `dodacqdoc.cls` (long-form deliverables), `dodacqmemo.cls` (memoranda), `dodacqspec.cls` (MIL-STD-961E specs with auto-numbered `\req` requirements), `beamerthemedodacq` (review decks) |
| `common/` | shared acronym table (`dodacronyms.tex`), pre-seeded `refs.bib` |
| `templates/core/` | AS, APB, PPP (+appendices incl. Cybersecurity Strategy), SEP, TEMP, LCSP, ADM, RIO, IP Strategy, HSI, LMDP, PESHE, DE/M&S, ISP, Data Mgmt Strategy, TRA, SSRA, CONOPS |
| `templates/cost/` | AoA study plan & report, CARD, IGCE, BCA, WBS (CSV-driven, MIL-STD-881F), IMP, EVM analysis, MSAR input, Manpower Estimate |
| `templates/mca|mta|swp|uca|dbs|services/` | pathway-specific documents per DoWI 5000.85/.80/.87/.81/.75/.74 |
| `templates/briefings/` | milestone review deck, quad chart, minutes |
| `templates/contracting/` | Acquisition Plan, Market Research, SOO/SOW/PWS, QASP, Source Selection Plan, RFP Sections L&M, J&A, RFI, D&F |
| `templates/engineering/specs/` | SSS, item specs (auto-numbered requirements + VCRM) |
| `templates/engineering/interfaces/` | ICD, IRS |
| `templates/engineering/design/` | HDD, SDD, SRS, SAD, trade study, analysis report, mass properties |
| `templates/engineering/verification/` | VCRM, test plan/procedure/report |
| `templates/engineering/software/` | SDP, STP, STD, STR, SVD |
| `templates/engineering/safety-reliability/` | FMECA, R&M, safety hazard analysis, TPM, MRA, CM Plan |
| `templates/engineering/cyber/` | SSP, SAP, SAR, POA&M (CSV), ConMon, TEMP cyber annex, CTT report, CVI, ACD, cATO/SBOM |
| `templates/engineering/sustainment/` | LORA, core logistics/DSOR, DMSMS, corrosion, training, demil/disposal |
| `templates/engineering/reviews/` | SRR, SFR, PDR, CDR, TRR, SVR, PRR, PCA packages (entry/exit checklists, data-package index, RID log) |
| `templates/engineering/tdp/` | MIL-STD-31000B TDP suite: CSV-driven index & parts lists, option worksheet, QAP, SCD, packaging, IUID, DFARS rights matrix, delivery/validation plan, pdfpages binder |
| `examples/` | showcase surface — auto-generated `gallery.md` indexing every template's rendered PDF (published to GitHub Pages on push to `main`), plus the filled-in `ghost-ppp` sample (fictitious program PPP with CUI markings) |
| `docs/` | `usage.md` (class API), `crosswalk.md` (template ↔ source map, generated), `roles/` (per-role usage guides, RACI matrix, lifecycle timelines) |

## Conventions

- Every template: `%% TEMPLATE / %% SOURCE / %% DID` header, guidance boxes per
  section (hidden by the `final` option), a submission-readiness checklist, and
  a reference list.
- Deliberately out of scope: JCIDS documents, technical manuals (S1000D),
  budget exhibits, the IMS itself, CSDR/IPMDAR data submissions, eMASS-native
  records, and fillable DD forms — see PLAN.md for rationale.
- No official seals ship in the repo; the title page uses a placeholder swap-in.
