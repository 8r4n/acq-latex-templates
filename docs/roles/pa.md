# Program Analyst / Scheduler — template guide

**Role snapshot.** The Program Analyst (PA) is the program office's schedule,
earned-value, and reporting engine across every Adaptive Acquisition Framework
(AAF) pathway — most heavily on Major Capability Acquisition (MCA) and Middle
Tier of Acquisition (MTA), where EVM and statutory reporting apply. DAWIA
alignment: Program Management functional area, with the EVM and schedule-analysis
competencies that some Components place under Business — Financial Management.
*Map this to your organization:* your office may split this role into a master
scheduler, an EVM analyst, and a program-integration analyst; combine or divide
the guidance accordingly. Component-dependent flags: MSAR narrative ownership
sometimes sits with the [BFM](bfm.md) or the PM staff; the WBS is PA-owned here
but some Components assign it to the cost estimator — if yours does, follow the
[BFM guide](bfm.md) workflow for it and keep the CSV round-trip discipline.

## Documents you own

You own the program's schedule and status backbone: the IMP, the WBS, EVM
analysis, MSAR input, and the recurring briefing products.

<!-- BEGIN GENERATED: own -->
| Template | Contributors | When | Pathways |
|---|---|---|---|
| `templates/briefings/minutes` | PM CE | as needed | all |
| `templates/briefings/quad-chart` | PM | recurring status battle rhythm | all |
| `templates/cost/evm-analysis` | BFM | monthly/quarterly after award | MCA MTA |
| `templates/cost/imp` | CE PM | contract award | MCA MTA |
| `templates/cost/ims` | CE PM | contract award; updated at each milestone and monthly for status | MCA MTA |
| `templates/cost/msar-input` | BFM PM | annual (President's Budget cycle) | MCA |
| `templates/cost/wbs` | CE BFM | Milestone A / contract award | MCA MTA |
| `templates/mca/milestone-checklist` | PM | each milestone | MCA |
<!-- END GENERATED: own -->

Ownership here means you draft, integrate contributor input, and route for the
listed signatures — the [Program Manager](pm.md) signs most of these, and the
[Chief Engineer](ce.md) co-reviews the IMP and WBS. The IMP and WBS are
contract-shaping documents: they are written before award, flowed into the RFP
by the [Contracting Officer](ko.md), and then become the frame every later cost
and schedule product must match. The briefing products (quad chart, minutes,
milestone checklist) are low-ceremony but high-frequency; keep their program
metadata blocks current so recurring rebuilds are a one-command affair. You
also maintain the Tier-1 desk cards (`templates/briefings/desk-cards/`) as a
contributor — each card is owned by its own role, but you regenerate and
rebuild them whenever the role guides or `raci.csv` change.

## Documents you contribute to

<!-- BEGIN GENERATED: contrib -->
| Template | Owner | When |
|---|---|---|
| `templates/briefings/desk-cards/ce` | CE | reference card (generated from raci.csv) |
| `templates/briefings/desk-cards/cy` | CY | reference card (generated from raci.csv) |
| `templates/briefings/desk-cards/ko` | KO | reference card (generated from raci.csv) |
| `templates/briefings/desk-cards/pm` | PM | reference card (generated from raci.csv) |
| `templates/briefings/desk-cards/psm` | PSM | reference card (generated from raci.csv) |
| `templates/briefings/desk-cards/te` | TE | reference card (generated from raci.csv) |
| `templates/briefings/review-deck` | PM | milestone and decision reviews |
| `templates/core/adm` | PM | each decision point (drafted for MDA) |
| `templates/core/apb` | PM | Milestone B (updates on breach) |
| `templates/core/rio` | PM | Milestone A; then continuous |
<!-- END GENERATED: contrib -->

### Which sections you write

- **ADM** (`templates/core/adm`): you draft the tasking/attachment matrix and
  track ADM-directed actions to closure; the [PM](pm.md) owns the decision text.
- **APB** (`templates/core/apb`): you write the schedule baseline section —
  milestone dates and threshold/objective values — reconciled to the IMP/IMS.
  The [BFM](bfm.md) writes the cost baseline.
- **RIO plan** (`templates/core/rio`): you maintain the schedule-risk content
  and the risk-register mechanics (IDs, review cadence, burn-down tracking).
- **Review deck** (`templates/briefings/review-deck`): you build the schedule,
  funding-status, and action-item backup slides for [PM](pm.md)-owned reviews.

## Documents you review or sign

<!-- BEGIN GENERATED: review -->
| Template | Owner | When |
|---|---|---|
<!-- END GENERATED: review -->

An empty table is expected — per `raci.csv` the PA holds no formal review or
signature seats. Your quality influence is exercised upstream, as the
integrator of everyone else's dates: when another role's document states a
schedule fact, verify it against the IMS before it leaves the building.

## Lifecycle timeline (MCA, with MTA/SWP notes)

1. **Pre-MS A / MDD:** stand up the battle rhythm — quad chart
   (`templates/briefings/quad-chart`) and minutes start now and never stop.
   Draft the preliminary WBS to frame the AoA cost work with the [BFM](bfm.md).
2. **Milestone A:** WBS baselined (`templates/cost/wbs`) — it must exist before
   the CARD and IGCE cite it. Start the milestone checklist
   (`templates/mca/milestone-checklist`) for MS B the day MS A closes.
3. **RFP development / contract award:** IMP (`templates/cost/imp`) written for
   the solicitation with the [CE](ce.md); events must mirror the SOW reviews.
   Sequencing advice: finish the IMP event/criteria skeleton *before* Section L
   asks offerors for an IMS, or you will grade schedules against nothing.
4. **Post-award through EMD:** EVM analysis (`templates/cost/evm-analysis`)
   monthly or quarterly from first IPMDAR delivery; feed variance narratives to
   the APB breach watch and the RIO register.
5. **Milestone B and each milestone after:** milestone checklist drives the
   document scrum; APB schedule section updated; MSAR input
   (`templates/cost/msar-input`) each President's Budget cycle once the program
   is MSAR-reportable.
6. **MTA:** same IMP/WBS/EVM set on a compressed clock — the 5-year limit makes
   the IMP's event criteria the transition-decision evidence. **SWP:** no EVM
   or MSAR; your quad chart and minutes carry the cadence, and the
   [SW lead](sw.md)'s roadmap replaces the IMP as the schedule spine.

## Workflows

### WBS with the `wbs.csv` round-trip (`templates/cost/wbs`)

1. Copy the template directory; fill the metadata block (`\ProgramName`,
   `\DocVersion`, `\DistributionStatement`, `\ChangeRecord`).
2. Edit **`wbs.csv`** (columns `level,wbs,element`), not the LaTeX table — the
   document renders it via `\csvreader`. Start from the MIL-STD-881F appendix
   for your commodity type; keep Level 2 verbatim.
3. Write a dictionary entry for every CSV row; document tailoring deviations.
4. Round-trip discipline: the CSV is the controlled source. Export it to the
   cost team and the CSDR plan; when they change structure, change the CSV and
   rebuild — never let the PDF and CSV diverge.
5. Build: `make one T=templates/cost/wbs`; add `final` to the class options to
   strip guidance boxes before signature routing to PM and CE.

### IMP (`templates/cost/imp`)

1. Copy, fill metadata, then build the Event → Accomplishment → Criteria
   hierarchy from the SOW review structure (SRR, SFR, PDR, CDR, TRR...).
2. Word criteria as outcomes (approved / released / verified), never
   activities; no calendar dates in the IMP — dates live in the IMS.
3. Keep E–A–C numbering aligned with the IMS coding fields so contractor
   schedules trace cleanly.
4. `make one T=templates/cost/imp`, compile with `final`, route to PM and CE.

### EVM analysis (`templates/cost/evm-analysis`)

1. Pull the IPMDAR dataset; record the data date and any data-quality issues
   up front.
2. For every threshold-breaching WBS element, write root cause, impact, and
   corrective action; reconcile SPI narrative with the critical path.
3. Compute independent EACs by at least two methods; compare to contractor EAC.
4. Mark contractor-proprietary data and distribution-control the output;
   `make one T=templates/cost/evm-analysis` and deliver on the battle rhythm.

## Quality bar — most-rejected findings

- IMP criteria worded as activities ("conduct testing") instead of verifiable
  outcomes; IMP containing calendar dates that belong in the IMS.
- IMS tasks that trace to no IMP criterion and aren't flagged level-of-effort.
- WBS Level 2 deviating from the MIL-STD-881F appendix without a tailoring
  rationale; dictionary includes/excludes that overlap between elements.
- WBS in the document not matching the CARD, cost estimate, or CSDR plan —
  the CSV round-trip exists to prevent exactly this.
- EVM reports with breaching elements but no root cause/impact/action, or an
  EAC narrative that ignores management-reserve burn.
- MSAR input whose cost and schedule facts disagree with the current APB.
- Quad charts and minutes missing distribution statements or carrying stale
  `\DocDate`/`\DocVersion` metadata.
- Milestone checklist rows without version-and-date status entries, or waived
  documents with no waiver ADM cited.

## Handoffs

- **From the [Chief Engineer](ce.md):** technical review entry/exit criteria
  and the drawing/spec tree — inputs to IMP criteria and WBS elements. Carried
  at the SEP/technical-review planning meetings.
- **From the [BFM](bfm.md):** cost-estimate structure and CSDR requirements
  shaping the WBS; funding facts for the MSAR input. Carried at the estimate
  kickoff and budget-drill meetings. **To the BFM:** the baselined `wbs.csv`
  and monthly EVM variance narratives.
- **From the [Contracting Officer](ko.md):** IPMDAR CDRL terms and delivery
  cadence. **To the KO:** the IMP for the RFP package, at RFP-development
  working sessions.
- **To the [PM](pm.md):** quad chart, minutes, EVM summary, milestone
  checklist status — the standing program-management review is your primary
  delivery vehicle; the milestone checklist scrub happens at each pre-milestone
  integrated product team.
- **From all leads:** status inputs for the quad chart and review-deck backups;
  collect them at the weekly leads' sync, not by ambush the night before.
