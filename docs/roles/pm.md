# Program Manager / Deputy PM — template guide

**Role snapshot.** The PM is the accountable official for the program under the
Adaptive Acquisition Framework: you select (with the Decision Authority) the
pathway, own the Acquisition Strategy and the baseline, and answer to the
Milestone Decision Authority at every decision point. DAWIA alignment: Program
Management functional area (practitioner/advanced level depending on ACAT).

*Map this to your organization.* Components retitle this role (Program Manager,
Product Manager, Materiel Leader, IPT Lead). Which authorities sit with you
versus the PEO/CAE is Component-dependent — in particular APB approval chains,
should-cost approval, and ADM drafting conventions. The CONOPS in this library
is PMO-drafted but sponsor-owned; confirm your requirements sponsor's role
before treating it as yours to approve. Where the RACI below says you own a
document, your Component may still reserve signature to the PEO or MDA.

## Documents you own

You are the owner of record for the pathway-defining and baseline documents —
the templates that state what the program is, what it promises, and what was
decided.

<!-- BEGIN GENERATED: own -->
| Template | Contributors | When | Pathways |
|---|---|---|---|
| `templates/briefings/desk-cards/pm` | PA | reference card (generated from raci.csv) | all |
| `templates/briefings/review-deck` | CE PA | milestone and decision reviews | all |
| `templates/core/adm` | PA | each decision point (drafted for MDA) | all |
| `templates/core/apb` | BFM PA CE | Milestone B (updates on breach) | MCA |
| `templates/core/as` | KO CE PSM BFM PPL | Milestone A; updated each milestone | all |
| `templates/core/conops` | CE TE | pre-Milestone A (sponsor-owned; PMO-drafted) | all |
| `templates/core/ip-strategy` | KO CDM CE | Milestone A; updated each milestone | all |
| `templates/core/lmdp` | CE TE | Milestone B (Component intel-dependent) | MCA |
| `templates/core/rio` | CE PA TE | Milestone A; then continuous | all |
| `templates/dbs/cip` | CE SW BFM | BCAC phase gates | DBS |
| `templates/dbs/cns` | CE BFM | BCAC start | DBS |
| `templates/mca/should-cost` | BFM | Milestone B/C | MCA |
| `templates/mta/acq-strategy` | KO CE BFM | MTA initiation | MTA |
| `templates/mta/rapid-fielding-plan` | PSM CE | MTA initiation (fielding path) | MTA |
| `templates/mta/rapid-prototyping-plan` | CE TE | MTA initiation (prototyping path) | MTA |
| `templates/mta/transition-plan` | CE PSM BFM | before 5-year MTA limit | MTA |
| `templates/services/acq-strategy` | KO PSM | services acquisition planning | SVC |
| `templates/swp/acq-strategy` | SW KO CY | SWP planning phase | SWP |
| `templates/swp/cns` | SW CE | SWP start | SWP |
| `templates/swp/user-agreement` | SW | SWP planning phase | SWP |
| `templates/swp/value-assessment` | SW BFM | annual | SWP |
| `templates/uca/assessment-disposition` | TE PSM | post-fielding assessment | UCA |
| `templates/uca/coa-analysis` | CE BFM | urgent need validated | UCA |
<!-- END GENERATED: own -->

Three ownership notes. The **Acquisition Strategy** (`templates/core/as`) is
the one document that must reconcile everyone else's plans — KO, CE, PSM, BFM,
and PPL are all contributors, and the checklist holds you to consistency with
the IP Strategy, the APB, and the IMS; "owning" it means running that
reconciliation, not writing every section. The **APB** (`templates/core/apb`)
is a contract with the MDA: every KPP/KSA value must match the validated
CDD/CPD verbatim and the cost values must match the MDA-approved cost position
— you sign first, but the signature page runs through the PEO/CAE chain to the
MDA. The **ADM** (`templates/core/adm`) is drafted by your office *for* the
MDA's signature; owning it means capturing decisions and taskings accurately,
not deciding them.

## Documents you contribute to

You contribute to nearly every strategy-level document owned by others; the
table lists the assignments of record.

<!-- BEGIN GENERATED: contrib -->
| Template | Owner | When |
|---|---|---|
| `templates/briefings/minutes` | PA | as needed |
| `templates/briefings/quad-chart` | PA | recurring status battle rhythm |
| `templates/contracting/acq-plan` | KO | pre-solicitation |
| `templates/contracting/df-memo` | KO | per contract action |
| `templates/contracting/ja` | KO | pre-award (other than full and open) |
| `templates/contracting/market-research` | KO | pre-solicitation |
| `templates/contracting/rfi` | KO | market research |
| `templates/contracting/rfp-lm` | KO | solicitation development |
| `templates/contracting/soo` | KO | solicitation development |
| `templates/contracting/ssp` | KO | pre-RFP release |
| `templates/core/lcsp` | PSM | Milestone B; updated each milestone |
| `templates/core/temp` | TE | Milestone B; updated each phase |
| `templates/cost/aoa-report` | BFM | pre-Milestone A |
| `templates/cost/aoa-study-plan` | BFM | Materiel Development Decision |
| `templates/cost/imp` | PA | contract award |
| `templates/cost/ims` | PA | contract award; updated at each milestone and monthly for status |
| `templates/cost/msar-input` | PA | annual (President's Budget cycle) |
| `templates/engineering/tdp/rights-matrix` | KO | proposal evaluation / TDP delivery |
| `templates/mca/milestone-checklist` | PA | each milestone |
| `templates/swp/roadmap` | SW | continuous (each planning increment) |
<!-- END GENERATED: contrib -->

### Sections you typically write

- **Contracting suite** (`templates/contracting/`): the program background,
  requirement description, and funding/priority context in the acquisition
  plan, J&A, RFI, Sections L&M, SOO, and source selection plan. The KO owns
  format and regulatory sufficiency; you own the program facts.
- **TEMP** (`templates/core/temp`): decision-support linkage — which test
  results inform which milestone or fielding decision — and resource/funding
  commitments.
- **LCSP** (`templates/core/lcsp`): program strategy context and the
  affordability/funding position the PSM's sustainment metrics hang from.
- **AoA study plan and report** (`templates/cost/aoa-*`): program framing,
  constraints, and schedule assumptions (CAPE and the study team own the
  analysis).
- **MSAR input, IMP, milestone checklist**: program narrative, event
  definitions, and disposition of each statutory/regulatory item.
- **Quad chart and minutes** (`templates/briefings/`): your inputs on status,
  risks, and actions; the Program Analyst assembles.

## Documents you review or sign

You are the default final reviewer for most program-office products; the table
lists where the RACI names you explicitly.

<!-- BEGIN GENERATED: review -->
| Template | Owner | When |
|---|---|---|
| `templates/briefings/minutes` | PA | as needed |
| `templates/briefings/quad-chart` | PA | recurring status battle rhythm |
| `templates/contracting/acq-plan` | KO | pre-solicitation |
| `templates/contracting/df-memo` | KO | per contract action |
| `templates/contracting/ja` | KO | pre-award (other than full and open) |
| `templates/contracting/market-research` | KO | pre-solicitation |
| `templates/contracting/pws` | KO | solicitation development |
| `templates/contracting/qasp` | KO | contract award |
| `templates/contracting/rfi` | KO | market research |
| `templates/contracting/rfp-lm` | KO | solicitation development |
| `templates/contracting/soo` | KO | solicitation development |
| `templates/contracting/sow` | KO | solicitation development |
| `templates/contracting/ssp` | KO | pre-RFP release |
| `templates/core/data-mgmt-strategy` | CDM | Milestone A with IP Strategy |
| `templates/core/de-ms-plan` | CE | Milestone A |
| `templates/core/hsi-plan` | SE | Milestone B |
| `templates/core/isp` | CE | Milestone B |
| `templates/core/lcsp` | PSM | Milestone B; updated each milestone |
| `templates/core/peshe` | SE | Milestone B |
| `templates/core/ppp` | PPL | every milestone and major review |
| `templates/core/sep` | CE | every milestone |
| `templates/core/ssra` | CE | Milestone B |
| `templates/core/temp` | TE | Milestone B; updated each phase |
| `templates/core/tra-report` | CE | Milestone B (statutory for MDAPs) |
| `templates/cost/aoa-report` | BFM | pre-Milestone A |
| `templates/cost/aoa-study-plan` | BFM | Materiel Development Decision |
| `templates/cost/bca` | BFM | as needed (product support decisions) |
| `templates/cost/card` | BFM | each milestone estimate cycle |
| `templates/cost/evm-analysis` | PA | monthly/quarterly after award |
| `templates/cost/igce` | BFM | per contract action |
| `templates/cost/imp` | PA | contract award |
| `templates/cost/ims` | PA | contract award; updated at each milestone and monthly for status |
| `templates/cost/manpower-estimate` | BFM | Milestone B (statutory for MDAPs) |
| `templates/cost/msar-input` | PA | annual (President's Budget cycle) |
| `templates/cost/wbs` | PA | Milestone A / contract award |
| `templates/engineering/cyber/acd` | CY | adversarial DT&E per TEMP |
| `templates/engineering/cyber/conmon` | CY | post-ATO continuous |
| `templates/engineering/cyber/ctt-report` | CY | early DT&E (mission-based cyber risk) |
| `templates/engineering/cyber/poam` | CY | continuous after assessment |
| `templates/engineering/cyber/sar` | CY | assessment complete |
| `templates/engineering/cyber/ssp` | CY | Milestone B / pre-ATO |
| `templates/engineering/cyber/temp-cyber-annex` | CY | with TEMP |
| `templates/engineering/design/trade-study` | CE | as needed (design decisions) |
| `templates/engineering/reviews/cdr` | CE | Critical Design Review |
| `templates/engineering/reviews/pca` | CDM | Physical Configuration Audit |
| `templates/engineering/reviews/pdr` | CE | Preliminary Design Review |
| `templates/engineering/reviews/prr` | CE | Production Readiness Review |
| `templates/engineering/reviews/sfr` | CE | System Functional Review |
| `templates/engineering/reviews/srr` | CE | System Requirements Review |
| `templates/engineering/reviews/svr` | CE | System Verification Review / FCA |
| `templates/engineering/reviews/trr` | TE | Test Readiness Review |
| `templates/engineering/safety-reliability/cmp` | CDM | Milestone A/B |
| `templates/engineering/safety-reliability/mra` | HW | pre-Milestone C |
| `templates/engineering/safety-reliability/shra` | SE | continuous per MIL-STD-882E |
| `templates/engineering/safety-reliability/tpm-report` | CE | recurring (program battle rhythm) |
| `templates/engineering/specs/sss` | CE | SFR (functional baseline) |
| `templates/engineering/sustainment/cla-dsor` | PSM | Milestone B/C |
| `templates/engineering/sustainment/demil-disposal` | PSM | Milestone C onward |
| `templates/engineering/sustainment/training-plan` | PSM | Milestone C / fielding |
| `templates/engineering/tdp/option-worksheet` | CDM | RFP development |
| `templates/engineering/tdp/rights-matrix` | KO | proposal evaluation / TDP delivery |
| `templates/engineering/verification/test-plan` | TE | pre-TRR |
| `templates/engineering/verification/test-report` | TE | post-test |
| `templates/engineering/verification/vcrm` | CE | SFR onward (living document) |
| `templates/mca/milestone-checklist` | PA | each milestone |
| `templates/swp/roadmap` | SW | continuous (each planning increment) |
<!-- END GENERATED: review -->

Review standard: you are reviewing for *decision integrity*, not technical
correctness (the CE covers that). Check that every document tells the same
story — same dates as the IMS and APB, same funding as the budget exhibits,
same risk posture as the RIO register — and that nothing in a subordinate plan
silently commits the program to money, schedule, or scope the AS and APB do
not contain. Signature on milestone documents (SEP, TEMP, LCSP, PPP) certifies
exactly that consistency.

## Lifecycle timeline

Ordered for MCA; MTA/SWP compressions noted at the end.

1. **Pre-MDD:** start the CONOPS shell (`templates/core/conops`) with the
   sponsor; frame the AoA study plan with the BFM before the Materiel
   Development Decision.
2. **Pre-Milestone A:** draft the Acquisition Strategy and IP Strategy
   together — the AS checklist requires the IP summary to match the standalone
   IP Strategy, so do not let them diverge from day one. Stand up the RIO plan
   (`templates/core/rio`); it is continuous from here.
3. **Milestone A:** AS, IP Strategy, RIO due; ADM drafted for the MDA. LMDP
   tasking starts if intelligence mission data applies (Component
   intel-dependent).
4. **Post-MS A through PDR:** update the AS as the acquisition approach firms;
   feed the CARD cycle the BFM runs before each estimate.
5. **Milestone B:** the heavy lift — APB (first formal baseline), AS update,
   should-cost memorandum (`templates/mca/should-cost`), ADM. Start the APB
   only after the CDD is validated: KPP values must be verbatim. Everything
   you sign at B (SEP, TEMP, LCSP, PPP) must reconcile with the APB you are
   signing the same month — sequence the APB tables first.
6. **EMD:** decision reviews per the review deck (`templates/briefings/review-deck`);
   milestone checklist (`templates/mca/milestone-checklist`) maintained
   continuously, not rebuilt before each milestone.
7. **Milestone C:** AS/APB updates, should-cost refresh, ADM; confirm the PSM's
   fielding documents are on the checklist.
8. **Production/fielding and sustainment:** APB breach management (updates on
   breach), MSAR inputs annually, RIO and quad-chart battle rhythm.

**MTA:** one document does the strategy work — `templates/mta/acq-strategy` at
initiation, plus the prototyping or fielding plan. Start the **transition
plan** (`templates/mta/transition-plan`) no later than the midpoint; the
five-year limit arrives faster than a follow-on pathway decision can be
staffed. **SWP:** you own the CNS, user agreement, acquisition strategy, and
annual value assessment (`templates/swp/`); the cadence is continuous, so
treat the value assessment as a standing annual deliverable, not an event.
**UCA:** COA analysis at validation, assessment & disposition post-fielding.

## Workflows

### Acquisition Strategy (`templates/core/as`)

1. Copy the template directory into your program workspace; keep the header
   comments (`%% SOURCE:`) intact.
2. Fill the metadata block: `\ProgramName`, `\ProgramAcronym`, `\ACAT`,
   `\Milestone`, distribution statement (and `cui` class option if needed).
3. Task contributor sections: KO (contracting approach), CE (technical),
   PSM (sustainment), BFM (resources), PPL (program protection summary). The
   template's guidance boxes tell each contributor what their section needs.
4. Run the checklist appendix as a pre-brief gate — especially IP-Strategy
   consistency and APB/IMS schedule reconciliation.
5. Compile clean: `make one T=templates/core/as`, then add the `final` class
   option to strip guidance boxes for the coordination draft.
6. Signature routing via `\AddSignature{}{}{}` entries and
   `\makesignaturepage`: PM, then PEO/CAE chain per your Component, with CE
   and KO as coordinating reviewers per the RACI.

### Acquisition Program Baseline (`templates/core/apb`)

1. Copy `templates/core/apb`; fill the metadata block.
2. Populate the three parameter sets in this order: performance (KPP/KSA
   verbatim from the validated CDD/CPD), schedule (reconciled to the IMS),
   cost (MDA-approved position, base-year dollars with base year identified).
   BFM and PA supply the cost and schedule tables; do not retype their numbers
   — paste from their source artifacts.
3. Verify threshold/objective pairs are internally consistent and testable
   (the checklist's most-failed item).
4. `make one T=templates/core/apb` with `final`; route signatures PM →
   PEO/CAE → MDA.

### Acquisition Decision Memorandum (`templates/core/adm`)

1. Copy `templates/core/adm`; this uses `dodacqmemo.cls` — fill
   `\MemoFor`, `\MemoSubject`, `\MemoRefs`.
2. Draft decision paragraphs with `\mpar`; attach the tasking matrix and APB
   via `\Attachments`.
3. `make one T=templates/core/adm`; route to the MDA's front office —
   `\SignatureBlock` carries the MDA, not you.

## Quality bar

Most-rejected findings on PM-owned documents:

- APB KPP/KSA values paraphrased instead of verbatim from the validated
  CDD/CPD.
- APB cost values not traceable to the MDA-approved cost position, or
  base year not identified.
- Threshold/objective pairs that are untestable or internally inconsistent.
- AS schedule events that disagree with the APB or current IMS.
- AS IP summary inconsistent with the standalone IP Strategy and CDRLs.
- Sole-source approach in the AS with no J&A referenced.
- Contract type and incentive choices not justified against program risk.
- ADM taskings without owners or due dates.
- Signature page missing the PEO/CAE chain or the MDA line.
- Distribution statement/CUI markings unverified before release (every
  checklist in the library ends with this; PM documents circulate widest).

## Handoffs

**Inputs you need:**

- [Chief Engineer](ce.md): technical approach for the AS; SEP, TRA, and
  review-package results before each decision review.
- [Contracting Officer](ko.md): contracting approach and J&A status for the
  AS; award dates for the APB schedule.
- BFM (Tier-2 guide pending): CARD-based cost position, budget exhibits,
  should-cost targets.
- [Product Support Manager](psm.md): sustainment strategy and O&S estimate
  for the AS and APB.
- [T&E Lead](te.md): TEMP decision-support linkage; test results ahead of
  milestone reviews.
- [Cybersecurity Lead](cy.md): authorization status and residual-risk posture
  before fielding decisions.

**Consumers of your outputs:** everyone — the AS and APB are the reconciliation
baseline for the SEP, TEMP, LCSP, PPP, and every contracting document.
Publish updates promptly; stale AS copies are how subordinate plans drift.

**Meetings that carry the handoffs:** the program management review /
battle-rhythm quad-chart cycle (status and risk), the integrated baseline
review (APB/IMS/EVM reconciliation), technical reviews chaired by the CE
(decision-review evidence), and milestone in-process reviews with the
PEO/MDA staff (checklist disposition).
