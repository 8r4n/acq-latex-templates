# MCA Lifecycle Overlay (DoWI 5000.85)

Who starts and delivers what, phase by phase, for a Major Capability
Acquisition program. Derived from the `trigger` column of [raci.csv](raci.csv);
role codes link to the role guides. **Starts** = work begins in this phase
(delivery comes later or is continuous); **Finishes / Delivers** = due at this
phase's gate or events. Documents marked "updated each milestone" reappear as
updates at every gate even where not repeated below.

## 1. Materiel Solution Analysis (MDD → Milestone A)

| Role | Starts | Finishes / Delivers |
|---|---|---|
| [PM](pm.md) | `templates/core/rio` (then continuous) | `templates/core/adm` (drafted for MDD and MS A), `templates/core/conops`, `templates/core/as`, `templates/core/ip-strategy` |
| [BFM](bfm.md) | | `templates/cost/aoa-study-plan` (at MDD), `templates/cost/aoa-report` (pre-MS A), `templates/cost/card` (MS A estimate cycle) |
| [CE](ce.md) | | `templates/core/sep` (MS A version), `templates/core/de-ms-plan` |
| [CDM](cdm.md) | `templates/engineering/safety-reliability/cmp` (due MS A/B) | `templates/core/data-mgmt-strategy` (with IP Strategy) |
| [PPL](ppl.md) | | `templates/core/ppp` (MS A version) |
| [PA](pa.md) | `templates/briefings/quad-chart`, `templates/briefings/minutes` (battle rhythm) | `templates/cost/wbs` (MS A), `templates/mca/milestone-checklist` (MS A) |
| [KO](ko.md) | `templates/contracting/rfi`, `templates/contracting/market-research` (for the TMRR contract) | `templates/contracting/acq-plan` (pre-solicitation) |

**Critical sequencing:** the AoA study plan is approved at MDD *before* the
AoA runs; the CARD precedes each estimate cycle, starting with the MS A cost
position; IP Strategy and Data Management Strategy go forward together at
MS A.

## 2. Technology Maturation & Risk Reduction (MS A → Milestone B)

| Role | Starts | Finishes / Delivers |
|---|---|---|
| [PM](pm.md) | | `templates/core/apb`, `templates/core/as` (update), `templates/core/lmdp`, `templates/mca/should-cost` (MS B), `templates/core/adm` |
| [CE](ce.md) | | `templates/core/tra-report` (statutory for MDAPs), `templates/core/ssra`, `templates/core/isp`, `templates/core/sep` (update) |
| [TE](te.md) | `templates/core/temp` (draft early) | `templates/core/temp` (MS B) |
| [CY](cy.md) | | `templates/engineering/cyber/ssp` (MS B / pre-ATO), `templates/engineering/cyber/temp-cyber-annex` (with TEMP) |
| [PSM](psm.md) | `templates/engineering/sustainment/dmsms` (MS B onward) | `templates/core/lcsp`, `templates/engineering/sustainment/cla-dsor` (MS B) |
| [SE](se.md) | | `templates/core/hsi-plan`, `templates/core/peshe`, `templates/engineering/sustainment/cpcp` |
| [BFM](bfm.md) | | `templates/cost/manpower-estimate` (statutory for MDAPs), `templates/cost/card` (MS B cycle), `templates/cost/igce` (EMD contract) |
| [KO](ko.md) | | `templates/contracting/sow` / `soo` / `pws`, `templates/contracting/rfp-lm`, `templates/contracting/ssp` (pre-RFP), `templates/contracting/ja`, `templates/contracting/df-memo`, `templates/engineering/tdp/rights-matrix` (proposal evaluation), `templates/contracting/qasp` (at award) |
| [CDM](cdm.md) | | `templates/engineering/safety-reliability/cmp`, `templates/engineering/tdp/option-worksheet` (RFP development) |
| [PA](pa.md) | `templates/cost/evm-analysis` (monthly/quarterly after award) | `templates/cost/imp`, `templates/cost/wbs` (contract award), `templates/mca/milestone-checklist` (MS B) |
| [PPL](ppl.md) | | `templates/core/ppp` (MS B update) |

**Critical sequencing:** CARD before the MS B estimate; the TEMP cyber annex
is delivered *with* the TEMP, not after it; TDP option worksheet and rights
matrix must be settled before RFP release; QASP finalizes at contract award.

## 3. Engineering & Manufacturing Development (SRR / SFR / PDR / CDR / TRR)

| Role | Starts | Finishes / Delivers |
|---|---|---|
| [CE](ce.md) | `templates/engineering/verification/vcrm` (SFR onward, living) | `templates/engineering/reviews/srr`, `sfr`, `pdr`, `cdr` packages; `templates/engineering/specs/sss` (functional baseline at SFR); `templates/engineering/specs/item-spec`, `templates/engineering/interfaces/icd` (PDR/CDR); `templates/engineering/interfaces/irs` (SRR→PDR) |
| [SW](sw.md) | `templates/engineering/software/svd` (each release) | `templates/engineering/software/sdp` (pre-SRR), `templates/engineering/design/srs` (SRR→PDR), `templates/engineering/design/sad` (pre-PDR), `templates/engineering/design/sdd` (CDR), `templates/engineering/software/stp`, `std` (pre-test), `str` (post-test) |
| [HW](hw.md) | `templates/engineering/design/mass-properties`, `templates/engineering/tdp/qap`, `scd`, `associated-lists` (CDR onward → PCA) | `templates/engineering/design/hdd`, `templates/engineering/design/analysis-report` (PDR/CDR evidence) |
| [TE](te.md) | | `templates/engineering/verification/test-plan`, `test-procedure` (pre-TRR), `templates/engineering/reviews/trr`, `templates/engineering/verification/test-report` (post-test) |
| [CY](cy.md) | `templates/engineering/cyber/poam` (continuous after assessment), `templates/engineering/cyber/acd` (adversarial DT&E per TEMP) | `templates/engineering/cyber/ctt-report` (early DT&E), `templates/engineering/cyber/sap`, `cvi`, `sar` |
| [SE](se.md) | `templates/engineering/safety-reliability/shra` (continuous per MIL-STD-882E) | `templates/engineering/safety-reliability/fmeca`, `rm-report` (PDR/CDR) |
| [PSM](psm.md) | | `templates/engineering/sustainment/lora` |
| [CDM](cdm.md) | `templates/engineering/tdp/tdp-index` (CDR → PCA) | |
| [PPL](ppl.md) | | `templates/core/ppp` (update at each major review) |

**Critical sequencing:** SRS and IRS baseline through SRR→PDR; the SSS
functional baseline (SFR) precedes the allocated baseline (PDR) and product
baseline (CDR); TDP elements — index, QAP, SCDs, associated lists — start
at CDR and mature toward PCA; TRR entry requires test plans, procedures,
and STP/STD already approved; the VCRM is live from SFR onward and gates SVR.

## 4. Production & Deployment (MS C, PRR, SVR/FCA, PCA, IOT&E)

| Role | Starts | Finishes / Delivers |
|---|---|---|
| [CE](ce.md) | | `templates/engineering/reviews/prr`, `templates/engineering/reviews/svr` (SVR/FCA) |
| [CDM](cdm.md) | | `templates/engineering/reviews/pca`, `templates/engineering/tdp/tdp-index`, `templates/engineering/tdp/binder`, `templates/engineering/tdp/mgmt-validation` (TDP delivery), `templates/engineering/tdp/iuid-plan` (MS C / production) |
| [HW](hw.md) | | `templates/engineering/safety-reliability/mra` (pre-MS C), `templates/engineering/tdp/associated-lists`, `scd`, `qap` (mature at PCA) |
| [PSM](psm.md) | `templates/engineering/sustainment/demil-disposal` (MS C onward) | `templates/engineering/sustainment/training-plan` (MS C / fielding), `templates/engineering/tdp/packaging`, `templates/engineering/sustainment/cla-dsor` (MS C update), `templates/core/lcsp` (update) |
| [TE](te.md) | | `templates/core/temp` (phase update for IOT&E), `templates/engineering/verification/test-report` (IOT&E) |
| [CY](cy.md) | `templates/engineering/cyber/conmon` (post-ATO continuous) | `templates/engineering/cyber/acd` (adversarial events supporting IOT&E) |
| [BFM](bfm.md) | | `templates/cost/card` (MS C cycle) |
| [PM](pm.md) | | `templates/core/adm` (MS C), `templates/core/as` (update), `templates/mca/should-cost` (MS C update), `templates/core/apb` (updates on breach) |
| [PA](pa.md) | | `templates/mca/milestone-checklist` (MS C), `templates/cost/msar-input` (annual, President's Budget cycle) |

**Critical sequencing:** the MRA supports the MS C decision *before* PRR
closes production risk; SVR/FCA verifies the functional baseline before PCA
fixes the product baseline; TDP validation (`mgmt-validation`) accompanies
TDP delivery events at/after PCA; IOT&E runs to the updated TEMP including
its cyber annex.

## 5. Operations & Support

| Role | Starts | Finishes / Delivers |
|---|---|---|
| [PSM](psm.md) | | `templates/engineering/sustainment/dmsms` (ongoing), `templates/engineering/sustainment/demil-disposal`, `templates/core/lcsp` (updates), `templates/engineering/sustainment/training-plan` (updates) |
| [BFM](bfm.md) | | `templates/cost/bca` (as needed for product support decisions, PSM contributing) |
| [CY](cy.md) | | `templates/engineering/cyber/conmon`, `templates/engineering/cyber/poam` (continuous) |
| [SE](se.md) | | `templates/engineering/safety-reliability/shra` (continuous) |
| [PM](pm.md) | | `templates/core/rio` (continuous) |
| [PA](pa.md) | | `templates/briefings/quad-chart`, `templates/briefings/minutes`, `templates/cost/msar-input` (while reporting applies) |

## Continuous / recurring across all phases

`templates/briefings/review-deck` (milestone and decision reviews),
`templates/engineering/safety-reliability/tpm-report` (program battle
rhythm), `templates/engineering/design/trade-study` (as needed for design
decisions), `templates/core/adm` (each decision point), and the per-contract
set `templates/cost/igce`, `templates/contracting/df-memo`,
`templates/contracting/ja` — the Phase 2 contracting cycle repeats for the
production solicitation and any follow-on action.
