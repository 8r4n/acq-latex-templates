# SWP Lifecycle Overlay (DoWI 5000.87)

Software Acquisition Pathway: a **planning phase** (capability need, user
agreement, strategy) followed by an **execution phase** of continuous
development and delivery — an MVP evolving to a **Minimum Viable Capability
Release expected within 1 year** of execution start, then continuous releases.
No milestones, no MDAP-style document gates: the rhythm is the release cycle
and the **annual value assessment**. Only templates whose
[raci.csv](raci.csv) pathway column includes SWP (or applies to all pathways)
appear here. Note: the SEP and TEMP are not SWP documents — engineering and
test intent live in the SWP acquisition strategy and its T&E approach.

## 1. Planning Phase

Ends when the acquisition strategy is approved and execution is authorized.

| Role | Starts | Finishes / Delivers |
|---|---|---|
| [PM](pm.md) | `templates/core/rio` (then continuous) | `templates/swp/cns` (SWP start), `templates/swp/acq-strategy`, `templates/swp/user-agreement`, `templates/core/ip-strategy`, `templates/core/conops`, `templates/core/adm` (execution decision) |
| [SW](sw.md) | `templates/swp/roadmap` (initial planning increments) | `templates/engineering/software/sdp` (pre-contract/start) |
| [CE](ce.md) | | `templates/core/de-ms-plan` |
| [CDM](cdm.md) | | `templates/core/data-mgmt-strategy`, `templates/engineering/safety-reliability/cmp` |
| [PPL](ppl.md) | | `templates/core/ppp` |
| [CY](cy.md) | `templates/engineering/cyber/ssp` (the ATO/cATO path starts on day one) | `templates/engineering/cyber/temp-cyber-annex` (with the T&E strategy) |
| [KO](ko.md) | | `templates/contracting/market-research`, `templates/contracting/acq-plan`, `templates/contracting/sow` / `pws`, `templates/contracting/rfp-lm`, `templates/contracting/qasp` (at award) |
| [BFM](bfm.md) | | `templates/cost/igce` (per contract action) |

**Sequencing:** the user agreement and CNS precede the acquisition strategy —
they define the capability the strategy commits to; the SSP and the cATO
groundwork start in planning so the first release is not blocked on
authorization.

## 2. Execution Phase (MVP → MVCR, continuous releases)

MVCR is expected within 1 year of execution start. Everything below runs on
release cadence or an annual clock, not on milestones — documents that would
be gate-reviewed in MCA are living artifacts here.

| Role | Starts | Finishes / Delivers |
|---|---|---|
| [PM](pm.md) | | `templates/swp/value-assessment` (**annual** — did fielded software deliver value?), `templates/core/adm` (as decisions arise) |
| [SW](sw.md) | | `templates/swp/roadmap` (each planning increment), `templates/engineering/design/srs`, `templates/engineering/design/sad`, `templates/engineering/design/sdd`, `templates/engineering/software/svd` (each release), `templates/engineering/software/stp`, `std` (pre-test), `str` (post-test) |
| [CE](ce.md) | `templates/engineering/verification/vcrm` (living) | `templates/engineering/reviews/srr` (requirements review, if held), `templates/engineering/interfaces/icd`, `templates/engineering/interfaces/irs`, `templates/engineering/design/trade-study` (as needed) |
| [CY](cy.md) | `templates/engineering/cyber/poam` (continuous after first assessment), `templates/engineering/cyber/conmon` (post-ATO continuous) | `templates/engineering/cyber/cato-sbom` (**every release**), `templates/engineering/cyber/ssp` (kept current for cATO), `templates/engineering/cyber/sap`, `sar`, `templates/engineering/cyber/ctt-report`, `cvi`, `acd` |
| [TE](te.md) | | `templates/engineering/verification/test-plan`, `test-procedure` (pre-TRR), `templates/engineering/reviews/trr` (per qualification event), `templates/engineering/verification/test-report` |
| [SE](se.md) | `templates/engineering/safety-reliability/shra` (continuous) | |
| [PA](pa.md) | `templates/briefings/quad-chart`, `templates/briefings/minutes` (battle rhythm) | |

**The three rhythms that matter:**

1. **Annual value assessment** (`templates/swp/value-assessment`) — PM-owned,
   BFM-reviewed; schedule it against the execution-start anniversary, and
   feed it from the roadmap and release history rather than reconstructing
   after the fact.
2. **Per-release cyber rhythm** — `cato-sbom` ships with every release;
   `poam` and `conmon` never close, they roll. Under cATO the SSP is a
   maintained artifact, not a one-time submission.
3. **1-year MVCR expectation** — the roadmap's first increments must trace to
   an MVCR date; if the SRS/SAD/test set for the MVP is still churning at
   month 9, the value assessment will show it.

## What is deliberately absent

Milestone-gated MCA documents (APB, CARD, TRA report, the MS checklist
machinery) and the SEP/TEMP pair do not apply here — their raci.csv pathway
columns exclude SWP. Test intent lives in the SWP acquisition strategy's T&E
approach, which is why `templates/engineering/cyber/temp-cyber-annex` attaches
to that strategy rather than to a TEMP. Embedded-software subsystems of a
hardware program follow the parent pathway's overlay
([MCA](timeline-mca.md) or [MTA](timeline-mta.md)) instead.

## Continuous / recurring across both phases

`templates/briefings/review-deck` (decision reviews),
`templates/engineering/safety-reliability/tpm-report` (battle rhythm — for
software, release and quality metrics), `templates/core/ppp` (updated at
every major review), `templates/core/adm` (each decision point), and the
per-contract-action set `templates/cost/igce`,
`templates/contracting/df-memo`, `templates/contracting/ja`.

Full owner/contributor/reviewer detail for every document above:
[raci.md](raci.md).
