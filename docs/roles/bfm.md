# Business Financial Manager & Cost Estimator — template guide

**Role snapshot.** The BFM owns the program's money story across the AAF: cost
estimates, the analytical documents that justify resourcing decisions, and the
statutory cost reporting that follows MDAP designation. The center of gravity is
MCA (CARD, manpower estimate, AoA support to CAPE), but every pathway needs the
IGCE and BCA muscle. DAWIA alignment: Business — Financial Management and
Business — Cost Estimating functional areas. *Map this to your organization:*
many offices split this into a budget/execution BFM and a cost estimator, and
AoA leadership may sit with a Component analytic agency rather than the program
office — this guide covers the program-office share either way.
Component-dependent flags: the WBS is [PA](pa.md)-owned in `raci.csv` (you
contribute); some Components put it under the cost estimator. AoA report
ownership is Component-dependent when a study team outside the PMO runs the
analysis — you still own the program's input and the cost annexes.

## Documents you own

You own the estimate-and-analysis suite: CARD, IGCE, both AoA documents, the
BCA, and the statutory Manpower Estimate.

<!-- BEGIN GENERATED: own -->
| Template | Contributors | When | Pathways |
|---|---|---|---|
| `templates/cost/aoa-report` | CE PM TE | pre-Milestone A | MCA DBS |
| `templates/cost/aoa-study-plan` | CE PM | Materiel Development Decision | MCA DBS |
| `templates/cost/bca` | PSM | as needed (product support decisions) | all |
| `templates/cost/card` | CE PSM SW HW | each milestone estimate cycle | MCA |
| `templates/cost/igce` | KO CE | per contract action | all |
| `templates/cost/manpower-estimate` | PSM SE | Milestone B (statutory for MDAPs) | MCA |
<!-- END GENERATED: own -->

The CARD is the keystone: it is the government's single technical description
for every estimator (program office, Component cost agency, CAPE), so its
discipline — every statement sourced and dated, every open item covered by a
directed assumption — is what makes independent estimates reconcilable. The
IGCE recurs with every contract action and is reviewed by both the
[KO](ko.md) and [PM](pm.md); treat it as source-selection-sensitive from the
first draft. The AoA pair bookends the pre-MS A phase, and the Manpower
Estimate is statutory for MDAPs at Milestone B — start it early because its
inputs come from outside your building.

## Documents you contribute to

<!-- BEGIN GENERATED: contrib -->
| Template | Owner | When |
|---|---|---|
| `templates/contracting/acq-plan` | KO | pre-solicitation |
| `templates/contracting/rfp-lm` | KO | solicitation development |
| `templates/contracting/ssp` | KO | pre-RFP release |
| `templates/core/apb` | PM | Milestone B (updates on breach) |
| `templates/core/as` | PM | Milestone A; updated each milestone |
| `templates/core/lcsp` | PSM | Milestone B; updated each milestone |
| `templates/cost/evm-analysis` | PA | monthly/quarterly after award |
| `templates/cost/msar-input` | PA | annual (President's Budget cycle) |
| `templates/cost/wbs` | PA | Milestone A / contract award |
| `templates/dbs/cip` | PM | BCAC phase gates |
| `templates/dbs/cns` | PM | BCAC start |
| `templates/engineering/design/trade-study` | CE | as needed (design decisions) |
| `templates/engineering/sustainment/cla-dsor` | PSM | Milestone B/C |
| `templates/mca/should-cost` | PM | Milestone B/C |
| `templates/mta/acq-strategy` | PM | MTA initiation |
| `templates/mta/transition-plan` | PM | before 5-year MTA limit |
| `templates/swp/value-assessment` | PM | annual |
| `templates/uca/coa-analysis` | PM | urgent need validated |
<!-- END GENERATED: contrib -->

### Which sections you write

- **APB** (`templates/core/apb`): the cost baseline — APUC/PAUC and RDT&E
  threshold/objective values reconciled to the current estimate.
- **Acquisition Strategy / MTA strategy / transition plan**
  (`templates/core/as`, `templates/mta/*`): the resource and affordability
  sections, funding profile, and will-cost/should-cost linkage.
- **LCSP** (`templates/core/lcsp`): O&S cost estimate content with the
  [PSM](psm.md).
- **Contracting suite** (`templates/contracting/acq-plan`, `rfp-lm`, `ssp`):
  budget/funding paragraphs of the AP, cost-evaluation factors in Section M,
  and the cost team's approach in the source selection plan.
- **EVM analysis** (`templates/cost/evm-analysis`): the [PA](pa.md) owns it;
  you supply funding-impact and EAC-affordability interpretation.
- **WBS** (`templates/cost/wbs`): dictionary alignment with the estimate
  structure and the CSDR plan.
- **MSAR input** (`templates/cost/msar-input`): cost and funding narratives.
- **Should-Cost memo** (`templates/mca/should-cost`): you build the targets
  and initiatives; the [PM](pm.md) owns and you review the final memo.
- **Trade studies, CIP/CNS, CLA/DSOR, SWP value assessment, UCA COA
  analysis:** the cost annex of each — same rule everywhere: show method,
  source, and base year.

## Documents you review or sign

<!-- BEGIN GENERATED: review -->
| Template | Owner | When |
|---|---|---|
| `templates/core/apb` | PM | Milestone B (updates on breach) |
| `templates/mca/should-cost` | PM | Milestone B/C |
| `templates/swp/value-assessment` | PM | annual |
| `templates/uca/coa-analysis` | PM | urgent need validated |
<!-- END GENERATED: review -->

Your review standard: does the number trace? Reject cost content whose base
year is unstated, whose rates have no dated source, or whose totals disagree
with the estimate of record. On the APB you are the co-reviewer certifying the
cost baseline is executable; on the value assessment and COA analysis you are
checking that benefit claims survive contact with the funding profile.

## Lifecycle timeline (MCA, with MTA/SWP notes)

1. **MDD:** AoA Study Plan (`templates/cost/aoa-study-plan`) approved before
   the study starts — CAPE (or delegee) approves it, so socialize early.
2. **Pre-MS A:** AoA Report (`templates/cost/aoa-report`) finished in time for
   CAPE assessment; first CARD (`templates/cost/card`) drafted for the MS A
   estimate cycle. Sequencing advice: start the CARD before the AS is final —
   estimators need it on the DoWI 5000.73 clock, and a late CARD delays every
   estimate downstream.
3. **Milestone A → B:** CARD matured each estimate cycle; Manpower Estimate
   (`templates/cost/manpower-estimate`) started at least a year before MS B
   (statutory for MDAPs — OUSD(P&R) coordination is slow); APB cost baseline
   written for MS B; should-cost targets set with the PM.
4. **Each contract action (any phase):** IGCE (`templates/cost/igce`) before
   the government touches proposals.
5. **EMD → MS C:** CARD updated for the MS C estimate; BCA
   (`templates/cost/bca`) whenever a product-support decision needs one, with
   the [PSM](psm.md).
6. **Annually:** MSAR input support on the President's Budget cycle.
7. **MTA:** no CARD/MSAR mandate, but the transition plan needs a
   transition-ready cost estimate before the 5-year limit. **SWP:** your
   recurring product is the cost content of the annual value assessment
   (`templates/swp/value-assessment`).

## Workflows

### CARD (`templates/cost/card`)

1. `cp -r templates/cost/card` into your working tree; fill the metadata
   block; PPPs of facts start here — set `\DistributionStatement` correctly
   and add the `cui` class option if the content warrants it.
2. Populate the technical description from the current configuration
   baseline; cite a source document and date for every statement. Where the
   program hasn't decided, write a directed estimating assumption — never
   leave a blank for the estimator to guess.
3. Fill the quantities table (development, production, spares, disposal) and
   the key cost-driver table; verify the WBS reference matches the
   [PA](pa.md)'s controlled `wbs.csv`.
4. `make one T=templates/cost/card`; compile with `final`; route to PM/CE
   review and deliver to all estimating teams on the event timeline.

### IGCE (`templates/cost/igce`)

1. Copy the template; scope the estimate to the exact PWS/SOW version,
   options included.
2. Build labor from a staffing analysis; document a dated source for every
   rate and factor; escalate with current OSD/OMB indices and show both BY
   and TY totals. Do not base the estimate on vendor quotes for this action.
3. Mark and handle as source-selection information.
4. `make one T=templates/cost/igce`; route through [KO](ko.md) and PM review.

### BCA (`templates/cost/bca`)

1. Copy the template; frame alternatives with the [PSM](psm.md) against the
   product-support decision at hand.
2. Cost each alternative with a consistent method and base year; make the
   status-quo baseline explicit; run sensitivity on the assumptions that
   drive the answer.
3. `make one T=templates/cost/bca`; PM reviews and the decision authority
   dispositions it.

## Quality bar — most-rejected findings

- CARD statements with no source document and date, or open program decisions
  with no directed estimating assumption.
- CARD quantities that omit spares or disposal; cost-driver values that lag
  the current configuration baseline.
- CARD/estimate WBS that disagrees with the MIL-STD-881F program WBS in force.
- IGCE labor hours reverse-engineered from an expected price rather than a
  staffing analysis; rates and factors without dated sources.
- IGCE escalated with stale indices, or missing BY/TY duality; vendor quotes
  used as the estimate basis.
- IGCE or SSP-related material not marked source-selection sensitive.
- Manpower Estimate inconsistent with the LCSP manpower content or the
  [SE lead](se.md)'s HSI manpower analysis.
- AoA cost annexes whose alternatives are costed with inconsistent methods or
  ground rules, making comparison meaningless.
- BCA with no explicit status-quo baseline or no sensitivity analysis.

## Handoffs

- **From the [Chief Engineer](ce.md):** configuration baseline, technical
  parameters, and TRA maturity for the CARD — carried at the estimate-cycle
  kickoff and configuration control boards.
- **From the [PA](pa.md):** controlled `wbs.csv`, IMS dates, EVM variance
  data — carried at the monthly program review. **To the PA:** funding facts
  for the MSAR input and APB watch.
- **From the [HW](hw.md) and [SW](sw.md) leads:** hardware quantities and
  software sizing (with basis) for the CARD, at the technical baseline
  reviews.
- **From the [PSM](psm.md):** sustainment concepts and O&S drivers for the
  LCSP cost section and BCA alternatives, at the product-support IPT.
- **From the [SE lead](se.md):** manpower/HSI drivers for the Manpower
  Estimate, at the HSI working group.
- **To the [KO](ko.md):** IGCE per contract action; Section M cost factors —
  carried at the acquisition strategy panel and RFP working sessions.
- **To the [PM](pm.md):** APB cost baseline, should-cost targets, and the
  affordability story for every milestone brief.
