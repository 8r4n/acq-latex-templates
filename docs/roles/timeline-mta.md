# MTA Lifecycle Overlay (DoWI 5000.80)

Middle Tier of Acquisition: rapid prototyping or rapid fielding, complete
within **5 years** of program start. There are no milestones — documents that
would be gated at MS A/B/C in MCA are drafted **concurrently** during
initiation and execution. Only templates whose [raci.csv](raci.csv) pathway
column includes MTA (or applies to all pathways) appear here. **Starts** =
work begins; **Finishes / Delivers** = due in this phase.

## 1. MTA Initiation

The decision to enter the pathway (documented in an ADM) triggers the MTA
strategy set *and*, compressed, most of what MCA spreads across MSA and TMRR.

| Role | Starts | Finishes / Delivers |
|---|---|---|
| [PM](pm.md) | `templates/core/rio` (then continuous) | `templates/mta/acq-strategy`, `templates/mta/rapid-prototyping-plan` *or* `templates/mta/rapid-fielding-plan` (per path), `templates/core/adm` (entry decision), `templates/core/conops`, `templates/core/as`, `templates/core/ip-strategy` |
| [CE](ce.md) | | `templates/core/sep`, `templates/core/de-ms-plan` |
| [CDM](cdm.md) | | `templates/core/data-mgmt-strategy`, `templates/engineering/safety-reliability/cmp` |
| [PPL](ppl.md) | | `templates/core/ppp` |
| [KO](ko.md) | | `templates/contracting/market-research`, `templates/contracting/rfi`, `templates/contracting/acq-plan`, `templates/contracting/sow` / `pws` / `soo`, `templates/contracting/rfp-lm`, `templates/contracting/ssp`, `templates/contracting/ja`, `templates/contracting/df-memo`, `templates/contracting/qasp` (at award) |
| [BFM](bfm.md) | | `templates/cost/igce` (per contract action) |
| [PA](pa.md) | `templates/briefings/quad-chart` (battle rhythm), `templates/cost/evm-analysis` (after award) | `templates/cost/wbs`, `templates/cost/imp` (contract award) |
| [TE](te.md) | `templates/core/temp` (draft with the strategy, not after it) | |
| [CY](cy.md) | `templates/engineering/cyber/ssp` (pre-ATO work starts now) | |

**Compressed cadence:** the contracting cycle, SEP, TEMP, and PPP all run in
parallel with strategy approval — there is no TMRR phase to absorb them.

## 2. Execution (within 2–5 years)

Technical reviews are held on the program's own schedule, often combined or
back-to-back; the review packages are the same.

| Role | Starts | Finishes / Delivers |
|---|---|---|
| [CE](ce.md) | `templates/engineering/verification/vcrm` (SFR onward, living) | `templates/engineering/reviews/srr`, `sfr`, `pdr`, `cdr` (compressed/combined); `templates/engineering/specs/sss`, `templates/engineering/specs/item-spec`, `templates/engineering/interfaces/icd`, `templates/engineering/interfaces/irs`; `templates/engineering/design/trade-study` (as needed) |
| [SW](sw.md) | `templates/engineering/software/svd` (each release) | `templates/engineering/software/sdp`, `templates/engineering/design/srs`, `templates/engineering/design/sdd`, `templates/engineering/software/stp`, `std`, `str` |
| [HW](hw.md) | `templates/engineering/design/mass-properties`, `templates/engineering/tdp/qap`, `scd`, `associated-lists` (CDR onward) | `templates/engineering/design/hdd`, `templates/engineering/design/analysis-report` |
| [TE](te.md) | | `templates/core/temp` (updated each phase), `templates/engineering/verification/test-plan`, `test-procedure`, `templates/engineering/reviews/trr`, `templates/engineering/verification/test-report` |
| [CY](cy.md) | `templates/engineering/cyber/poam` (continuous after assessment) | `templates/engineering/cyber/temp-cyber-annex` (with TEMP), `templates/engineering/cyber/ssp`, `sap`, `sar`, `templates/engineering/cyber/ctt-report`, `cvi`, `acd` |
| [SE](se.md) | `templates/engineering/safety-reliability/shra` (continuous) | `templates/engineering/safety-reliability/fmeca`, `rm-report` |
| [PSM](psm.md) | `templates/engineering/sustainment/dmsms` | `templates/core/lcsp`, `templates/engineering/sustainment/lora` |
| [CDM](cdm.md) | `templates/engineering/tdp/tdp-index` (CDR onward) | |
| [PA](pa.md) | | `templates/cost/evm-analysis` (monthly/quarterly), `templates/briefings/minutes` |

**Compressed cadence:** cyber assessment (SAP→SAR→POA&M) overlaps DT&E
rather than following it; the LCSP matures alongside design, since transition
planning cannot wait for a "Milestone C" that does not exist here.

## 3. Transition / Off-Ramp (before the 5-year limit)

The transition plan is due **before** the 5-year statutory limit — start it
mid-execution, not at the end. Off-ramps: transition to MCA or another
pathway, field, or terminate.

| Role | Starts | Finishes / Delivers |
|---|---|---|
| [PM](pm.md) | `templates/mta/transition-plan` (mid-execution) | `templates/mta/transition-plan` (before 5-year limit), `templates/core/adm` (transition decision) |
| [CE](ce.md) | | `templates/engineering/reviews/svr` (SVR/FCA), `templates/engineering/reviews/prr` (if entering production) |
| [CDM](cdm.md) | | `templates/engineering/reviews/pca`, `templates/engineering/tdp/tdp-index`, `templates/engineering/tdp/binder`, `templates/engineering/tdp/mgmt-validation`, `templates/engineering/tdp/iuid-plan` |
| [HW](hw.md) | | `templates/engineering/safety-reliability/mra` (pre-production decision) |
| [PSM](psm.md) | `templates/engineering/sustainment/demil-disposal` | `templates/engineering/sustainment/cla-dsor`, `templates/engineering/sustainment/training-plan` (fielding), `templates/engineering/tdp/packaging` |
| [CY](cy.md) | `templates/engineering/cyber/conmon` (post-ATO continuous) | |
| [KO](ko.md) | | `templates/engineering/tdp/rights-matrix` (TDP delivery) |

**Compressed cadence:** SVR/FCA, PCA, and TDP delivery cluster at transition;
in MCA these spread across an entire Production & Deployment phase. If the
off-ramp is an MCA program of record, the transition plan maps every artifact
above to its MCA milestone home.

## What is deliberately absent

The MCA milestone statutory set — APB, CARD estimate cycles, TRA report,
Manpower Estimate, ISP, and the MS A/B/C checklist machinery — is not part of
this pathway (their raci.csv pathway column reads `MCA`). If your MTA effort
transitions to an MCA program, those documents come due at the receiving
milestone; the [MCA overlay](timeline-mca.md) shows where. Budget authors'
time for them in the transition plan, not after the ADM.

## Continuous / recurring across all phases

`templates/briefings/review-deck` (decision reviews),
`templates/engineering/safety-reliability/tpm-report` (battle rhythm),
`templates/engineering/design/trade-study` (as needed),
`templates/core/ppp` (updated at every major review), and
`templates/core/adm` (each decision point). The contracting cycle in Phase 1
repeats for any follow-on action, with `templates/cost/igce`,
`templates/contracting/df-memo`, and `templates/contracting/ja` per action.
