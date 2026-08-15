# Plan: Role-Tailored Usage Guidance for the Template Library

Goal: a guidance set under `docs/roles/` that tells each engineering and
program-management role exactly which of the 118 templates they own,
contribute to, or review; when in the lifecycle each is due; and how to
produce it — so a new team member can find their documents without reading
all of PLAN.md or the DoWI library.

---

## 1. Role inventory

Generic roles aligned to DAWIA functional areas (Components retitle these;
each guide opens with a "map this to your organization" note).

**Program management track**
| # | Role | Anchor documents |
|---|---|---|
| PM | Program Manager / Deputy PM | AS, APB, ADM inputs, RIO, MTA/SWP/UCA pathway docs, milestone checklists |
| PA | Program Analyst / Scheduler | IMP, EVM analysis, MSAR input, quad chart, minutes |
| BFM | Business Financial Manager & Cost Estimator | CARD, IGCE, AoA cost, BCA, WBS, Manpower Estimate |
| KO | Contracting Officer / Specialist + COR | all of templates/contracting/, CDRL–DID alignment |
| PSM | Product Support Manager / Logistician | LCSP, LORA, CLA/DSOR, DMSMS, CPCP, training, demil, BCA |
| PPL | Program Protection Lead / Security Manager | PPP + appendices, SCRM, AT summary, CUI marking practices |

**Engineering track**
| # | Role | Anchor documents |
|---|---|---|
| CE | Chief Engineer / Lead Systems Engineer | SEP, specs (SSS/item), ICD/IRS, trade studies, TRA, review packages (SRR→PCA), TPM |
| HW | Hardware Design Lead | HDD, analysis reports, mass properties, FMECA, TDP suite |
| SW | Software Lead | SDP, SRS, SDD, SAD, STP/STD/STR, SVD, SWP pathway docs, cATO/SBOM |
| TE | Test & Evaluation Lead | TEMP, test plan/procedure/report, VCRM, TRR/SVR packages, cyber T&E coordination |
| CY | Cybersecurity Lead (ISSM/ISSE) | SSP, SAP/SAR, POA&M, ConMon, Cybersecurity Strategy appendix, TEMP cyber annex, CTT/CVI/ACD |
| SE | Specialty Engineering Lead (safety/R&M/HSI/ESOH) | SHRA, R&M report, HSI Plan, PESHE, MRA |
| CDM | Configuration & Data Manager | CMP, record-of-changes discipline, TDP index/rights matrix, data-mgmt strategy, IUID |

13 guides. PM, CE, TE, CY, PSM, KO are Tier 1 (highest demand); the rest Tier 2.

## 2. The RACI backbone (single source of truth)

The core artifact is `docs/roles/raci.csv`: one row per template
(`template path, owner, contributors, reviewers, lifecycle trigger, pathway
applicability`). Everything else derives from it:

- `scripts/gen-role-docs.sh` generates (a) the master RACI matrix
  `docs/roles/raci.md` and (b) the three "your documents" tables injected
  into each role guide — so 13 guides never drift from each other or from
  the template inventory.
- CI check: every `templates/**/main.tex` must appear in exactly one
  owner row (no orphan templates, no double-owners); build fails otherwise.

Populating the O/C/R assignments is the real intellectual work of this
effort — validate against the governing policies (PM signs the AS; CE owns
the SEP; TEMP is TE-owned but PM-signed; SSP is CY-owned with CE
contributing the architecture; every contracting doc is KO-owned with
program roles as contributors, etc.). Where authority genuinely varies by
Component, mark the owner "PM or CE (Component-dependent)" rather than
guessing.

## 3. Per-role guide structure (fixed skeleton)

Each guide is `docs/roles/<role>.md`, ~4–6 pages, same eight sections:

1. **Role snapshot** — where the role sits in the AAF, DAWIA alignment,
   "map to your organization" note.
2. **Documents you own** — generated table: template path, governing source
   (pulled from crosswalk), when due, who signs.
3. **Documents you contribute to** — generated table + *which sections*
   you write (e.g., CY writes PPP Appendix C; TE writes SEP verification
   sections).
4. **Documents you review or sign** — generated table.
5. **Lifecycle timeline** — what to start at each milestone/technical
   review, ordered; includes the "start the TEMP before the CDD is final"
   class of sequencing advice.
6. **Workflows** — step-by-step for the role's 2–3 highest-frequency
   documents: copy template → fill metadata → role-specific data flows
   (CSV round-trips for POA&M/WBS/TDP, `\req`/VCRM discipline for specs,
   review-package assembly from existing artifacts) → compile with `final`
   → signature routing.
7. **Quality bar** — what reviewers reject most, distilled from the
   templates' submission-readiness checklists plus role lore (e.g., VCRM
   rows with no test event; POA&M dates in the past; SOW tasks with no CDRL).
8. **Handoffs** — inputs you need from other roles (link their guides),
   consumers of your outputs, and the coordination meetings where each
   handoff happens.

## 4. Lifecycle overlays (cross-role view)

Guides answer "what do *I* do"; overlays answer "what does the *team* do
when": `docs/roles/timeline-mca.md` — a phase-by-phase chart (pre-MS A →
sustainment) listing, per event, which role starts/finishes which document.
Abbreviated variants for MTA and SWP (their compressed cadences are exactly
where role confusion is worst). Derived from the `lifecycle trigger` column
of raci.csv where possible.

## 5. Desk cards (optional final phase)

One-page printable quick reference per Tier-1 role, built on the repo's own
beamer theme (`aspectratio=169`, quad layout): owned docs, next-due logic,
top-5 quality checks. Dogfoods the classes and gives teams something to pin up.

## 6. Phases

1. **Framework** — role inventory finalized, raci.csv schema, generator
   script, guide skeleton with generated-table markers, CI orphan check.
2. **RACI population** — assign O/C/R + lifecycle trigger for all 118
   templates; cross-check owner assignments against the governing DoWIs;
   review pass specifically for Component-dependent authorities.
3. **Tier-1 guides** — PM, CE, TE, CY, PSM, KO.
4. **Tier-2 guides** — PA, BFM, PPL, HW, SW, SE, CDM.
5. **Lifecycle overlays** — MCA full, MTA and SWP abbreviated.
6. **Desk cards + integration** — README links, crosswalk cross-links,
   `make roles` target regenerating all derived content.

## 7. Design decisions & risks

- **Markdown for guides** (readable in the repo/hub where teams browse),
  LaTeX only for desk cards. Guides link to template paths; they never
  duplicate the in-template guidance boxes — the guide says *when/who/why*,
  the template says *what goes in section 3.2*. One statement per fact,
  one home per statement.
- **Generated tables, hand-written narrative**: the tables that will rot
  (role↔template maps) are generated from raci.csv; the advice that won't
  (workflows, quality lore) is hand-written.
- **Role taxonomy risk**: Components organize differently (e.g., ISSM under
  the CIO chain, not the program). Mitigation: the snapshot section's
  mapping note + O/C/R flags for Component-dependent items.
- **Scope guard**: this is usage guidance for *these templates*, not career
  or certification guidance — link to DAU functional-area pages for that.
