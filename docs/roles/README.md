# Role Guidance

Role-tailored usage guidance for the template library. Each guide tells one
role which templates it owns, contributes to, and reviews, and when in the
lifecycle each is due. The guides say **when / who / why**; the guidance boxes
embedded in each template say **what goes in each section**. Nothing here
duplicates template content — start from your role guide, then open the
template it points you to.

## Roles

Tier 1 guides (marked **T1**) cover the highest-demand roles — read these
first if you are staffing a new program office.

| Code | Title | Guide | Scope |
|---|---|---|---|
| PM **(T1)** | Program Manager / Deputy PM | [pm.md](pm.md) | AS, APB, ADM inputs, RIO, pathway strategy docs, milestone checklists |
| PA | Program Analyst / Scheduler | [pa.md](pa.md) | IMP, EVM analysis, MSAR input, quad chart, minutes |
| BFM | Business Financial Manager & Cost Estimator | [bfm.md](bfm.md) | CARD, IGCE, AoA cost, BCA, WBS, Manpower Estimate |
| KO **(T1)** | Contracting Officer / Specialist + COR | [ko.md](ko.md) | All of `templates/contracting/`, CDRL–DID alignment, data rights |
| PSM **(T1)** | Product Support Manager / Logistician | [psm.md](psm.md) | LCSP, LORA, CLA/DSOR, DMSMS, training, demil/disposal |
| PPL | Program Protection Lead / Security Manager | [ppl.md](ppl.md) | PPP + appendices, SCRM, CUI marking practices |
| CE **(T1)** | Chief Engineer / Lead Systems Engineer | [ce.md](ce.md) | SEP, specs, ICD/IRS, trade studies, TRA, review packages SRR–PCA |
| HW | Hardware Design Lead | [hw.md](hw.md) | HDD, analysis reports, mass properties, TDP hardware elements |
| SW | Software Lead | [sw.md](sw.md) | SDP, SRS, SDD, SAD, STP/STD/STR, SVD, SWP roadmap support |
| TE **(T1)** | Test & Evaluation Lead | [te.md](te.md) | TEMP, test plan/procedure/report, TRR, cyber T&E coordination |
| CY **(T1)** | Cybersecurity Lead (ISSM/ISSE) | [cy.md](cy.md) | SSP, SAP/SAR, POA&M, ConMon, TEMP cyber annex, CTT/CVI/ACD |
| SE | Specialty Engineering Lead | [se.md](se.md) | SHRA, R&M report, FMECA, HSI Plan, PESHE, corrosion |
| CDM | Configuration & Data Manager | [cdm.md](cdm.md) | CM Plan, TDP index/binder, data-management strategy, IUID, PCA |

Each guide opens with a "map this to your organization" note — Components
retitle these roles, but the document ownership pattern holds.

## How the machinery works

- **[raci.csv](raci.csv) is the single source of truth.** One row per
  template: owner, contributors, reviewers, lifecycle trigger, pathway
  applicability. If a role assignment is wrong, fix it there.
- **`make roles` regenerates all derived content** — the master matrix
  [raci.md](raci.md) and the "documents you own / contribute to / review"
  tables inside each role guide (via `scripts/gen-role-docs.sh`).
- **CI enforcement**: `scripts/check-raci.sh` fails the build if any
  `templates/**/main.tex` lacks exactly one owner row — no orphan templates,
  no double-owners.
- **Edit the CSV, not the tables.** Generated tables in the guides carry
  markers; hand edits there are overwritten on the next `make roles`.

## Cross-role lifecycle overlays

The guides answer "what do *I* do"; the timelines answer "what does the
*team* do when":

- [timeline-mca.md](timeline-mca.md) — full Major Capability Acquisition
  lifecycle (DoWI 5000.85), pre-MS A through Operations & Support
- [timeline-mta.md](timeline-mta.md) — Middle Tier of Acquisition
  (DoWI 5000.80), initiation → execution → transition within 2–5 years
- [timeline-swp.md](timeline-swp.md) — Software Acquisition Pathway
  (DoWI 5000.87), planning → execution with MVP/MVCR and continuous releases

Master role-by-template matrix: [raci.md](raci.md) (generated).
