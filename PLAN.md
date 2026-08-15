# Plan: DoW Acquisition Deliverable LaTeX Templates

Templates for the document deliverables produced under the DoW **Adaptive Acquisition
Framework (AAF)** (https://aaf.dau.edu/), which defines six acquisition pathways
governed by the DoWI 5000 series and supported by twelve functional-area guidebooks
(https://aaf.dau.edu/guidebooks/).

**Scope note:** These templates encode *format and outline structure only*. Content
requirements are owned by the current DoWI/DoWM issuances and guidebooks; each template
cites its source outline so users can verify against the latest version. All templates
are UNCLASSIFIED shells with CUI-marking *support*; the author is responsible for
actual classification and marking decisions.

---

## 1. Architecture

### Shared document class: `dodacqdoc.cls`
One class used by every long-form deliverable, providing:

- **Metadata interface** (key–value): program name, ACAT level, pathway, milestone/phase,
  PM / PEO / Component, version, date, POC.
- **Pathway option** (`mca`, `mta`, `uca`, `swp`, `dbs`, `services`) adjusting title-page
  labels and boilerplate.
- **Title page** with program info block and signature/coordination page.
- **Markings**: distribution statements A–F (selectable), CUI banner/footer markings per
  DoWI 5200.48 (optional `cui` option with category + dissemination controls), portion
  marking macros (`\pm{CUI}{...}`).
- **Front matter**: record of changes table, executive summary environment, TOC/LOF/LOT.
- **Acronyms** via `glossaries-extra`, backed by a shared `common/acronyms.tex`
  database of standard DoW acquisition acronyms.
- **Styling**: `fancyhdr` headers/footers, `booktabs`/`longtable` tables, requirements
  and traceability table environments, risk-matrix (5×5) macro, schedule/timeline helpers.
- **References**: `hyperref` + `biblatex` with entries pre-seeded for the 5000-series
  issuances and guidebooks.

### Secondary classes
- `dodacqmemo.cls` — official memorandum format (ADMs, waivers, designation memos,
  D&Fs, program charters, MOAs/MOUs — charter and agreement variants ship as templates
  on this class).
- `dodacqbrief` — a `beamer` theme for milestone/decision reviews (LaTeX counterpart to
  the AAF's PPTX IPR briefing template).

---

## 2. Template inventory

### Tier 1 — Core cross-pathway deliverables (highest reuse, published outlines)
| Template | Source outline / guidance |
|---|---|
| Acquisition Strategy (AS) | DoWI 5000.85 + pathway variants |
| Acquisition Program Baseline (APB) | APB Guidance for MCA (Jul 2025, on guidebooks page) |
| Program Protection Plan (PPP) | PPP Outline & Guidance v2.0 (on guidebooks page) |
| Systems Engineering Plan (SEP) | OUSD(R&E) SEP outline; Systems Engineering Guidebook |
| Test & Evaluation Master Plan (TEMP) | DoWI 5000.89; T&E guidebooks |
| Life Cycle Sustainment Plan (LCSP) | LCSP outline; Product Support Manager Guidebook |
| Cybersecurity Strategy | DoWI 5000.90; CIO library |
| Acquisition Decision Memorandum (ADM) | memo class |
| Risk, Issue & Opportunity Management Plan | DoW RIO Guide |
| Intellectual Property (IP) Strategy | IP Guidebook for DoW Acquisition |
| Human Systems Integration Plan | HSI Guidebook (May 2022) |
| Lifecycle Mission Data Plan (LMDP) | Intelligence Support (ISTAAF) Guidebook |
| PESHE (Environment, Safety & Occupational Health Evaluation) | DoWI 5000.88 / SE Guidebook |
| Digital Engineering / M&S Implementation Plan | M&S for T&E Guidebook; DE strategy guidance |
| Information Support Plan (ISP) | DoWI 8330.01 (interoperability / Net-Ready) |
| Data Management Strategy | DoWI 5010.44 (companion to IP Strategy) |
| Technology Readiness Assessment (TRA) Report | DoW TRA Guidance (Milestone B statutory for MDAPs) |
| Spectrum Supportability Risk Assessment (SSRA) | DoWI 4650.01 |
| CONOPS / OMS/MP support document | requirements-sponsor owned; PMO-drafted shell |

The PPP template includes its mandated appendices as sub-files: Criticality Analysis,
Supply Chain Risk Management (SCRM), Anti-Tamper plan summary, and the Cybersecurity
Strategy (which is formally submitted as a PPP appendix per the PPP Outline &
Guidance v2.0) — so the program-protection package builds as one coherent document.

### Tier 2 — Analysis, cost & program control documents
| Template | Source |
|---|---|
| Analysis of Alternatives (AoA) Study Plan & Report | CAPE AoA guidance; AoA Cost Handbook |
| Cost Analysis Requirements Description (CARD) | DoW Cost Estimating Guide |
| Independent Government Cost Estimate (IGCE) | Cost Estimating and Analysis guidebooks |
| Business Case Analysis (BCA) | Product Support BCA guidance |
| Work Breakdown Structure (WBS) + WBS Dictionary | MIL-STD-881F; CSV-driven like the TDP lists |
| Integrated Master Plan (IMP) | IMP/IMS Preparation & Use Guide |
| EVM / schedule analysis report | EVMIG; Guide to PM Business Processes |
| Modernized Selected Acquisition Report (MSAR) narrative input | MSAR Preparation & Review Guidance (on guidebooks page) |
| Manpower Estimate Report | statutory for MDAPs (10 U.S.C.) |

### Tier 3 — Pathway-specific deliverables
- **MCA**: Milestone A/B/C document checklists, Capability Development Document (CDD)
  support annexes, Should-Cost memo.
- **MTA (5000.80)**: abbreviated MTA Acquisition Strategy, Rapid Prototyping /
  Rapid Fielding plans, Transition Plan, Cost Estimate summary.
- **Software (5000.87)**: Capability Needs Statement (CNS), User Agreement,
  Software Acquisition Strategy, Value Assessment, Product Roadmap snapshot.
- **UCA (5000.81)**: Course of Action analysis, Assessment & Disposition documents.
- **DBS (5000.75)**: Capability Needs Statement, Capability Implementation Plan,
  BCAC phase-gate documents.
- **Services (5000.74)**: Services Acquisition Strategy, services requirements
  roadmap (contract-vehicle documents live in Tier 7, shared by all pathways).

### Tier 4 — Briefings & supporting artifacts
- Beamer milestone decision review / In-Process Review deck.
- Program status ("quad chart") one-pager.
- Meeting minutes / memo-for-record.

### Tier 5 — Engineering & technical-review deliverables
The documents engineers submit to the program office across the technical review chain
defined in the Systems Engineering Guidebook and Engineering of Defense Systems
Guidebook: **ASR → SRR → SFR → PDR → CDR → TRR → SVR/FCA → PRR → PCA**.

Many of these are contractually defined by **Data Item Descriptions (DIDs)** from the
ASSIST database; each template cites its DID number and follows that DID's content
outline so a submission is deliverable-compliant under a CDRL.

**Specifications & interfaces**
| Template | Source / DID |
|---|---|
| System/Subsystem Specification (SSS) | DI-IPSC-81431 / MIL-STD-961E format |
| Item Performance & Item Detail Specification | MIL-STD-961E |
| Interface Control Document (ICD) | DI-SESS-81248 style |
| Interface Requirements Specification (IRS) | DI-IPSC-81434 |

**Design documentation (PDR/CDR data package)**
| Template | Source / DID |
|---|---|
| Hardware Design Description | DI-SESS class DIDs |
| Software Design Description (SDD) | DI-IPSC-81435 |
| Software Requirements Specification (SRS) | DI-IPSC-81433 |
| Software Architecture Description | ISO/IEC/IEEE 42010 |
| Trade Study Report | DI-SESS-81998 |
| Engineering Analysis Report (structural, thermal, EMI/EMC, etc.) | generic analysis-report shell |
| Mass Properties Report | SAWE RP A-3 style |

**Verification & test**
| Template | Source / DID |
|---|---|
| Verification Cross-Reference Matrix (VCRM) | longtable-based, auto-numbered |
| Test Plan / Test Procedure / Test Report set | DI-NDTI-80808 / -80603 style |
| Software Development Plan (SDP) | DI-IPSC-81427 |
| Software Test Plan / Description / Report | DI-IPSC-81438/-81439/-81440 |
| Software Version Description (SVD) | DI-IPSC-81442 |

**Specialty engineering**
| Template | Source / DID |
|---|---|
| FMEA/FMECA Report | MIL-STD-1629A style |
| Reliability & Maintainability Allocations/Predictions Report | DI-SESS DIDs |
| System Safety Hazard Analysis / Safety Assessment Report | MIL-STD-882E |
| Technical Performance Measures (TPM) status report | SE Guidebook |
| Manufacturing/Producibility Assessment | MRL Deskbook |
| Configuration Management Plan (CMP) | EIA-649 / DI-SESS-81875 |

**Sustainment & training engineering**
| Template | Source |
|---|---|
| Level of Repair Analysis (LORA) Report | MIL-STD-1390 style / IPS element guidance |
| Core Logistics / Depot Source of Repair analysis | 10 U.S.C. 2464; LCSP annex |
| DMSMS Management Plan | SD-22 |
| Corrosion Prevention & Control Plan | DoWI 5000.67 |
| System Training Plan | IPS Element Guidebook (training) |
| Demilitarization & Disposal Plan | LCSP annex; DoWM 4160.28 |

**Cybersecurity & cyber T&E** (aligned to the cyber guidebook suite on the AAF
guidebooks page and DoWI 8510.01 RMF)
| Template | Source |
|---|---|
| System Security Plan (SSP) | DoWI 8510.01 RMF; NIST SP 800-18 structure |
| Security Assessment Plan & Security Assessment Report | RMF; eMASS-compatible section structure |
| Plan of Action & Milestones (POA&M) | RMF; CSV-driven longtable like the TDP lists |
| Continuous Monitoring (ConMon) Strategy | RMF; CIO cybersecurity library |
| Cyber DT&E annex to the TEMP | DoWM 5000.103; DoW Cyber DT&E Guidebook |
| Cyber Table Top (CTT) Report | DoW Cyber Table Top Guide v3.1 |
| Cooperative Vulnerability Identification (CVI) test plan/report | DoW Cyber DT&E Guidebook |
| Adversarial Cybersecurity DT&E (ACD) test plan/report | DoW Cyber DT&E Guidebook |
| CVPA / Adversarial Assessment OT plans | Cyber OT&E Guidebook (Feb 2025) |
| cATO evidence package index + SBOM report (Software pathway) | DevSecOps Fundamentals; CIO cATO guidance |

**Review packages** (one per technical review: SRR, SFR, PDR, CDR, TRR, SVR/FCA, PRR, PCA)
- Entry/exit criteria compliance checklist (pre-populated from the SE Guidebook tables).
- Review data-package index (maps each required artifact to the tiers above).
- Beamer review deck skeleton sectioned to the review's agenda.
- Action item / Review Item Discrepancy (RID) log and review minutes.

### Tier 6 — Technical Data Package (TDP) suite
Per **MIL-STD-31000B**, a TDP is a mix of CAD-native elements (drawings, 3D models)
and document/tabular elements. The suite handles the TDP two ways:

**1. Authorable elements** — LaTeX templates for the document-type TDP elements:
| Template | Source / DID family |
|---|---|
| TDP Index / Technical Data Package List | DI-SESS-80776 (TDP) |
| TDP Option Selection Worksheet | MIL-STD-31000B appendix checklists |
| Associated lists: Parts List / Data List / Wiring List (BOM-style) | DI-SESS-81000-series associated lists |
| Quality Assurance Provisions (QAP) | QAP DIDs |
| Source/Specification Control Document (text portions) | MIL-STD-31000B / ASME Y14.24 |
| Packaging data sheets | MIL-STD-2073 |
| IUID Marking Plan | MIL-STD-130 / DoW IUID guidance |
| Data Rights Assertions & Markings Matrix | DFARS 252.227-7017 assertions table; 7013/7014 legend macros |
| TDP Management/Delivery Plan; TDP Validation Report | MIL-STD-31000B validation appendix |

Tabular elements (TDP index, parts/data/wiring lists) are **data-driven**: rows live in
CSV files and are rendered into `longtable`s at build time (via `datatool` or a small
generator script), so engineers maintain the BOM in a spreadsheet or export it from
PLM/CAD, and the document stays in sync.

**2. Binder assembly** — a `tdp-binder` template that compiles the complete deliverable
TDP as one PDF: LaTeX cover, index, and authored elements, with drawing/model PDFs
exported from CAD pulled in via `pdfpages`. The binder overlays every imported page
with the required distribution statement / CUI banner / data-rights legend (via
`pdfpages` pagecommand hooks), adds PDF bookmarks per element, and stamps revision and
CAGE-code footers — producing a submission-ready package the program office can accept
as a single artifact. TDP type (conceptual / developmental / production) is a template
option that toggles which elements the index requires.

CAD models, STEP files, and native drawing formats remain out of scope as *content*;
the binder references them by filename/hash in the TDP index for delivery alongside
the PDF.

### Tier 7 — Contracting & solicitation documents (cross-pathway)
Every pathway ends in a contract action; these were previously scattered or
Services-only. All follow FAR/DFARS structure conventions:

| Template | Source |
|---|---|
| Acquisition Plan | FAR Part 7.1 / DFARS 207.1 (distinct from the Acquisition Strategy) |
| Market Research Report | FAR Part 10 |
| Statement of Objectives (SOO) / Statement of Work (SOW) / PWS | MIL-HDBK-245E; Services Acquisition guidance |
| Quality Assurance Surveillance Plan (QASP) | FAR 46.4 |
| Source Selection Plan (SSP) | DoW Source Selection Procedures (on guidebooks page) |
| RFP Sections L & M (instructions to offerors, evaluation factors) | FAR 15.2; Source Selection Procedures |
| Justification & Approval (J&A) for other than full & open competition | FAR 6.3 |
| RFI / Sources Sought notice | FAR Part 10 |
| Determination & Findings (D&F) | memo class |

The SOW template pairs with the Tier 5 DID citations: each SOW task that generates a
data deliverable cross-references the DID its template implements, keeping the
contract's CDRL list and this repository's template set aligned.

---

## 3. Repository layout

```
acq-latex-templates/
├── README.md                  # catalog matrix (pathway × document), quick start
├── PLAN.md
├── Makefile                   # latexmk-driven; `make all`, `make <template>`
├── .github/workflows/ci.yml   # build every template + example on push
├── cls/
│   ├── dodacqdoc.cls
│   ├── dodacqmemo.cls
│   └── beamerthemedodacq.sty
├── common/
│   ├── acronyms.tex           # shared DoW acronym database
│   ├── distribution.tex       # distribution statements A–F text
│   ├── refs.bib               # 5000-series + guidebook citations
│   └── logos/                 # placeholder seals (user swaps in own)
├── templates/
│   ├── core/                  # Tier 1 (as/, apb/, ppp/, sep/, temp/, lcsp/, ...)
│   ├── cost/                  # Tier 2
│   ├── mca/  mta/  swp/  uca/  dbs/  services/   # Tier 3
│   ├── briefings/             # Tier 4
│   ├── contracting/           # Tier 7 (acq plan, SOW/PWS/SOO, QASP, SSP, L&M, J&A)
│   └── engineering/           # Tier 5
│       ├── specs/  design/  interfaces/  verification/
│       ├── software/  safety-reliability/  cyber/  sustainment/
│       ├── reviews/           # srr/ sfr/ pdr/ cdr/ trr/ svr/ prr/ pca/
│       └── tdp/               # Tier 6: elements/ (index, lists, QAP, rights matrix,
│                              #   packaging, IUID) + binder/ (pdfpages assembly)
├── examples/                  # one filled-in sample per template (fictitious program)
└── docs/
    ├── usage.md               # class options, marking macros, build instructions
    └── crosswalk.md           # template ↔ policy/guidebook source mapping
```

Each template directory: `main.tex` (outline with guidance comments at every section
explaining what belongs there, citing the source paragraph) + `metadata.tex`
(program-specific fill-ins) so upgrades to the shared class don't touch user content.

---

## 4. Phases

1. **Foundation** — repo scaffold, `dodacqdoc.cls` with title page / markings /
   front matter / acronyms, memo class, Makefile + latexmk, CI on a TeX Live container.
   Exit: a "hello world" deliverable builds with full front matter and CUI markings.
2. **Tier 1 core templates** — start with PPP and APB (both have current published
   outlines on the guidebooks page to encode section-by-section), then AS, SEP, TEMP,
   LCSP, Cybersecurity Strategy, ADM, RIO, IP Strategy.
3. **Tier 2 cost/analysis templates.**
4. **Tier 3 pathway-specific sets** — one pathway at a time; MTA and Software first
   (shortest document sets, most demand).
5. **Tier 4 briefing theme + quad chart.**
6. **Tier 5 engineering/technical-review templates** — start with the CDR data package
   (specs, SDD/hardware design description, ICD, VCRM, review checklist/deck/minutes),
   then generalize backward to PDR/SRR and forward to TRR/SVR. A `dodacqspec.cls`
   variant handles MIL-STD-961E numbered-requirement conventions (`\req{}` macro with
   auto-numbering, "shall"-statement tracking, and VCRM cross-referencing). The
   cybersecurity suite follows: RMF artifacts (SSP/SAR/POA&M) first since every program
   needs an authorization package, then the cyber T&E documents (CTT report, CVI/ACD
   plans, TEMP cyber annex) keyed to the DoW Cyber DT&E Guidebook process.
7. **Tier 6 TDP suite** — authorable elements first (index, associated lists, QAP,
   rights matrix — all CSV-driven), then the `pdfpages` binder with marking overlays
   and bookmarks. Exit: a sample TDP for the fictitious program binds authored elements
   plus placeholder drawing PDFs into one marked, bookmarked deliverable.
8. **Tier 7 contracting & solicitation** — SOW/PWS/SOO and QASP first (used by every
   pathway), then Source Selection Plan and RFP Sections L & M, then the FAR Part 7/10
   planning documents.
9. **Polish** — filled-in examples for every template, crosswalk doc, acronym database
   expansion, README catalog, versioning/tagged release.

## 5. Design decisions & risks

- **Engine**: pdfLaTeX-compatible baseline (widest toolchain support in gov environments),
  tested also under XeLaTeX/LuaLaTeX for font flexibility. Times-like font
  (`newtx`) to match typical DoW document conventions.
- **Outline fidelity**: several documents (PPP, APB, SEP, TEMP, LCSP) have *mandated*
  outlines — encode headings verbatim and mark optional sections. Where outlines are
  DoW Component-specific, provide the OSD version and note tailoring points.
- **Currency risk**: guidance changes frequently (the AAF site logs changes). Mitigate
  with `docs/crosswalk.md` recording source document + version + date checked for each
  template, and a CHANGELOG.
- **Templates ≠ good documents**: format compliance is necessary but not sufficient.
  Three mitigations: (1) every section carries guidance comments quoting the source
  policy paragraph and stating what a reviewer looks for; (2) each template ships a
  submission-readiness checklist (derived from guidebook review criteria and OSD
  document-review common findings); (3) `docs/crosswalk.md` maps every template to its
  governing issuance so authors read the guidance, not just fill in blanks.
- **RMF artifacts live in eMASS** on many programs — the SSP/SAR/POA&M templates target
  programs that author these as documents (or need review drafts before eMASS entry);
  the POA&M's CSV-driven table imports/exports cleanly for that workflow.
- **Forms are out of scope**: true DD forms (e.g., DD 1423 CDRL) are fillable PDFs, not
  reproducible documents — templates link to the official forms instead.
- **Deliberate exclusions** (documented in README so users know where to go instead):
  JCIDS requirements documents (ICD/CDD/CPD — requirements-sponsor owned, KM/DS
  templates); technical manuals (MIL-STD-40051 / S1000D — XML/IETM toolchains, not
  LaTeX); budget exhibits (R-docs/P-forms — generated by Component budget systems);
  Integrated Master Schedule (a scheduling-tool artifact; only the IMP and schedule
  *narrative* are templated); CSDR/EVM data submissions (CADE/system-native, e.g.
  IPMDAR datasets); eMASS-native RMF records (document templates serve drafting and
  review only).
- **No official seals/marks** ship in the repo; placeholders only.
