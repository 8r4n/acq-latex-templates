# Specialty Engineering Lead — template guide

*(system safety, reliability & maintainability, human systems integration, ESOH)*

**Role snapshot.** The Specialty Engineering Lead (SE) owns the analyses that
run *across* the design rather than inside one piece of it: system safety
hazard analysis, FMECA, R&M allocations and predictions, the HSI Plan, the
PESHE, and corrosion prevention. Safety and R&M obligations apply on every AAF
pathway; the HSI Plan, PESHE, and CPCP are MCA milestone documents. DAWIA
alignment: Engineering and Technical Management (specialty engineering
competencies). *Map this to your organization:* on large programs this is four
people (safety, R&M, HSI, ESOH) sharing one guide; on small ones it is one
engineer with the [CE](ce.md) backstopping. Component-dependent flags: hazard
risk-acceptance authority levels are set by Component implementation of
MIL-STD-882E — name the actual authority, don't guess; HSI Plan ownership sits
with the program on some Components and with a Component HSI office on others.

## Documents you own

You own the cross-cutting analysis suite: hazards, failure modes, reliability,
human integration, environment, and corrosion.

<!-- BEGIN GENERATED: own -->
| Template | Contributors | When | Pathways |
|---|---|---|---|
| `templates/core/hsi-plan` | CE PSM TE | Milestone B | MCA |
| `templates/core/peshe` | CE PSM | Milestone B | MCA |
| `templates/engineering/safety-reliability/fmeca` | HW SW | PDR/CDR | all |
| `templates/engineering/safety-reliability/rm-report` | HW SW | PDR/CDR; updated with test data | all |
| `templates/engineering/safety-reliability/shra` | HW SW TE | continuous per MIL-STD-882E | all |
| `templates/engineering/sustainment/cpcp` | HW PSM | Milestone B | MCA |
<!-- END GENERATED: own -->

The SHRA is continuous per MIL-STD-882E — it is the running risk ledger every
test event and fielding decision draws on, so its authority comes from
reconciliation with the hazard tracking system of record, not from the prose.
FMECA and the R&M report are design-review evidence that update with test
data; both depend on [HW](hw.md)/[SW](sw.md) design inputs, which makes your
schedule hostage to theirs — book the data handoffs early. The HSI Plan and
PESHE are Milestone B documents reviewed by PM and CE; the CPCP rides the same
milestone with CE review.

## Documents you contribute to

<!-- BEGIN GENERATED: contrib -->
| Template | Owner | When |
|---|---|---|
| `templates/core/sep` | CE | every milestone |
| `templates/cost/manpower-estimate` | BFM | Milestone B (statutory for MDAPs) |
| `templates/engineering/design/analysis-report` | HW | PDR/CDR evidence |
| `templates/engineering/reviews/cdr` | CE | Critical Design Review |
| `templates/engineering/reviews/pdr` | CE | Preliminary Design Review |
| `templates/engineering/reviews/sfr` | CE | System Functional Review |
| `templates/engineering/reviews/srr` | CE | System Requirements Review |
| `templates/engineering/safety-reliability/mra` | HW | pre-Milestone C |
| `templates/engineering/safety-reliability/tpm-report` | CE | recurring (program battle rhythm) |
| `templates/engineering/sustainment/demil-disposal` | PSM | Milestone C onward |
| `templates/engineering/sustainment/lora` | PSM | EMD phase |
| `templates/engineering/sustainment/training-plan` | PSM | Milestone C / fielding |
| `templates/engineering/tdp/qap` | HW | CDR onward |
<!-- END GENERATED: contrib -->

### Which sections you write

- **SEP** (`templates/core/sep`): the specialty-engineering sections — R&M
  program, system safety approach, HSI and ESOH integration — of the
  [CE](ce.md)'s plan.
- **Manpower Estimate** (`templates/cost/manpower-estimate`): HSI
  manpower/personnel domain analysis feeding the [BFM](bfm.md)'s statutory
  estimate.
- **Analysis reports** (`templates/engineering/design/analysis-report`):
  reliability and safety-relevant analysis content in [HW](hw.md)-owned
  reports.
- **Review packages** (`templates/engineering/reviews/srr|sfr|pdr|cdr`):
  safety, R&M, and HSI status and open-risk summaries.
- **MRA** (`templates/engineering/safety-reliability/mra`): quality and
  reliability threads of the [HW](hw.md) lead's assessment.
- **TPM report** (`templates/engineering/safety-reliability/tpm-report`):
  R&M technical performance measures.
- **Sustainment set** (`templates/engineering/sustainment/demil-disposal`,
  `lora`, `training-plan`): HAZMAT/demil content, R&M data for repair-level
  analysis, and the HSI training domain in [PSM](psm.md)-owned documents.
- **QAP** (`templates/engineering/tdp/qap`): reliability-critical
  characteristics and their inspection levels in the [HW](hw.md) lead's QAP.

## Documents you review or sign

<!-- BEGIN GENERATED: review -->
| Template | Owner | When |
|---|---|---|
<!-- END GENERATED: review -->

An empty table is expected — `raci.csv` assigns SE no formal review seat.
Note the distinction from risk acceptance: MIL-STD-882E residual-risk
acceptance is signed by the designated acceptance authority (CAE/PEO/PM by
risk level), which your SHRA documents but you do not sign. Your practical
review lane is the safety-release check before any test event with people in
the loop — coordinate that with the [TE lead](te.md).

## Lifecycle timeline (MCA, with MTA/SWP notes)

1. **Pre-MS A → SRR:** stand up the hazard tracking system and the first
   SHRA iteration
   (`templates/engineering/safety-reliability/shra`) — MIL-STD-882E is
   continuous, so "start at PDR" is already late. Seed R&M allocations from
   the draft CDD with the [CE](ce.md).
2. **Milestone B (the crunch):** HSI Plan (`templates/core/hsi-plan`), PESHE
   (`templates/core/peshe`), and CPCP
   (`templates/engineering/sustainment/cpcp`) all due. Sequencing advice:
   draft the PESHE NEPA/EO 12114 schedule before the TEMP locks test venues
   — environmental documentation lead times can move test dates.
3. **PDR:** FMECA (`templates/engineering/safety-reliability/fmeca`) at
   functional level; R&M report
   (`templates/engineering/safety-reliability/rm-report`) with allocations
   and first predictions.
4. **CDR:** FMECA to piece-part/interface depth on the frozen baseline; R&M
   predictions updated; feed Category I/II failure modes to the SHRA and
   maintenance-significant items to the [PSM](psm.md)'s LORA.
5. **TRR → test:** safety releases for every event involving personnel;
   SHRA updated as test data scores hazards; R&M growth curve tracks scored
   test data (FRACAS reconciled).
6. **Milestone C → fielding:** residual-risk acceptances complete at the
   right authority level with user-representative concurrence; demil/HAZMAT
   content into the [PSM](psm.md)'s disposal planning.
7. **MTA:** same safety obligation, compressed — tailor analysis depth, never
   the risk-acceptance chain. **SWP:** software safety criticality (SHRA
   software content with the [SW lead](sw.md)) is the main recurring duty.

## Workflows

### SHRA (`templates/engineering/safety-reliability/shra`)

1. Copy the directory; fill metadata; set the distribution statement with
   the [PPL](ppl.md).
2. Export the hazard table from the hazard tracking system of record and
   note the export date — the document is a snapshot of the system, never a
   fork of it.
3. Use the approved (tailored) severity/probability matrix; the template's
   `\riskL`/`\riskM`/`\riskH`/`\riskS` macros render the colored matrix
   cells.
4. For every residual High/Serious risk, name the acceptance authority and
   the user-representative concurrence plan; cite verification evidence for
   every credited mitigation; address software safety criticality for
   safety-significant functions with the [SW lead](sw.md).
5. `make one T=templates/engineering/safety-reliability/shra`; compile with
   `final`; CE and PM review.

### FMECA (`templates/engineering/safety-reliability/fmeca`)

1. Copy; identify the exact design baseline (drawing/model revision)
   analyzed — an unversioned FMECA is unreviewable.
2. Document ground rules, indenture level, and failure-rate sources; build
   worksheets from [HW](hw.md)/[SW](sw.md) design data.
3. Ensure every Category I/II failure mode has a corrective action or a
   written acceptance rationale; keep the criticality matrix consistent with
   worksheet entries.
4. Push results both directions: hazards to the SHRA tracking system,
   maintenance-significant items to logistics (LORA, maintenance planning).
5. `make one T=templates/engineering/safety-reliability/fmeca`; CE reviews.

### R&M report (`templates/engineering/safety-reliability/rm-report`)

1. Copy; trace the requirements table to current CDD/CPD and specification
   values; check allocations roll up mathematically to the system number.
2. List method and data-source vintage for every prediction; give every
   negative margin a corrective action with owner and date.
3. Update the growth curve from scored test data, reconciled with FRACAS;
   coordinate results with the RAM-C update, SEP, and LCSP owners.
4. `make one T=templates/engineering/safety-reliability/rm-report`; reissue
   at PDR/CDR and as test data matures.

## Quality bar — most-rejected findings

- SHRA hazard table not reconciled with the hazard tracking system (or no
  export date given); risk matrix deviating from the approved tailoring.
- Residual High/Serious risks with no named acceptance authority or no
  user-representative concurrence plan; mitigations credited without cited
  verification evidence.
- FMECA against an unidentified or stale design baseline; Category I/II
  failure modes with neither corrective action nor acceptance rationale.
- R&M allocations that don't roll up; predictions with no method or
  data-source vintage; growth curve unreconciled with FRACAS.
- PESHE NEPA schedule that omits planned test/basing/fielding actions or
  dates the paperwork after the action it covers; PFAS/ODS items not
  explicitly dispositioned.
- Missing safety releases for test events involving personnel.
- HSI Plan skipping domains without a documented "no significant issues"
  rationale, or HSI tasks unresourced in the IMS.
- Cross-document inconsistency — SHRA/PESHE/HSI Plan disagreeing with the
  SEP, TEMP, or LCSP on the same facts.

## Handoffs

- **From the [HW](hw.md) and [SW](sw.md) leads:** design data, failure
  modes, derating evidence, and safety-critical function lists — carried at
  the reliability/safety working group. **To them:** hazard-driven design
  constraints and reliability-critical characteristics (QAP inputs).
- **To/from the [TE lead](te.md):** safety releases before test; scored test
  data back into the SHRA and growth curve — carried at TRR and post-test
  data scrubs.
- **To the [PSM](psm.md):** FMECA maintenance-significant items, R&M data
  for LORA, HAZMAT/demil content, HSI training-domain input — carried at
  the sustainment IPT.
- **To the [BFM](bfm.md):** HSI manpower drivers for the Manpower Estimate,
  at the HSI working group.
- **To the [CE](ce.md):** SEP specialty sections, TPM (R&M) status, and
  review-package content — carried at technical reviews. **From the CE:**
  requirement changes that re-open allocations.
- **To the [PM](pm.md):** the residual-risk ledger and acceptance packages
  routed up the MIL-STD-882E authority chain at milestone and fielding
  decisions.
