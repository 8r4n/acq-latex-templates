# Product Support Manager / Lead Logistician — template guide

**Role snapshot.** The PSM owns the sustainment case: the LCSP and the
supporting analyses (LORA, CLA/DSOR, DMSMS, training, demil/disposal) that
turn the twelve Integrated Product Support elements into a funded, executable
support strategy under DoWI 5000.91. For MDAPs the PSM is a statutory
position. DAWIA alignment: Life Cycle Logistics functional area.

*Map this to your organization.* Titles vary (PSM, Lead Logistician, ILS
Manager, Sustainment Lead). Two authorities are strongly Component-dependent:
the depot source of repair process runs through Component DSOR boards and the
statutory core-logistics determination (10 U.S.C. 2464), and the training plan
must follow the Component-directed format (Army STRAP, Navy NTSP — the
template is Component-neutral; verify before drafting). Independent logistics
assessments are Component-run; the LCSP checklist requires their findings
dispositioned.

## Documents you own

You own the sustainment planning and analysis set.

<!-- BEGIN GENERATED: own -->
| Template | Contributors | When | Pathways |
|---|---|---|---|
| `templates/briefings/desk-cards/psm` | PA | reference card (generated from raci.csv) | all |
| `templates/core/lcsp` | CE BFM PM | Milestone B; updated each milestone | MCA MTA |
| `templates/engineering/sustainment/cla-dsor` | BFM | Milestone B/C | MCA MTA |
| `templates/engineering/sustainment/demil-disposal` | SE | Milestone C onward | all |
| `templates/engineering/sustainment/dmsms` | HW CDM | Milestone B onward | all |
| `templates/engineering/sustainment/lora` | HW SE | EMD phase | MCA MTA |
| `templates/engineering/sustainment/training-plan` | SE TE | Milestone C / fielding | all |
| `templates/engineering/tdp/packaging` | HW | production/fielding | MCA MTA |
<!-- END GENERATED: own -->

Ownership notes. The **LCSP** (`templates/core/lcsp`) is the milestone
document — due at B and updated at every milestone — and it is the
reconciliation point for everything else you own: the checklist requires the
core/DSOR determination documented, all twelve IPS elements addressed with
owner and funding status, and consistency with the AS, SEP, TEMP, and
manpower estimate. The **CLA/DSOR determination**
(`templates/engineering/sustainment/cla-dsor`) is statutory and runs on the
Component's board schedule, not yours — treat its lead time as a program
constraint. The **LORA** (`templates/engineering/sustainment/lora`) is only
as good as its inputs: failure rates must trace to the current R&M/FMECA
baseline owned by the SE lead, and its decisions must reconcile with the
maintenance plan, the LCSP, and the DSOR submissions — three documents you
own plus one you feed.

## Documents you contribute to

You write the supportability content of strategy, cost, and engineering
documents owned by others.

<!-- BEGIN GENERATED: contrib -->
| Template | Owner | When |
|---|---|---|
| `templates/contracting/market-research` | KO | pre-solicitation |
| `templates/contracting/pws` | KO | solicitation development |
| `templates/contracting/qasp` | KO | contract award |
| `templates/core/as` | PM | Milestone A; updated each milestone |
| `templates/core/hsi-plan` | SE | Milestone B |
| `templates/core/peshe` | SE | Milestone B |
| `templates/cost/bca` | BFM | as needed (product support decisions) |
| `templates/cost/card` | BFM | each milestone estimate cycle |
| `templates/cost/manpower-estimate` | BFM | Milestone B (statutory for MDAPs) |
| `templates/engineering/reviews/prr` | CE | Production Readiness Review |
| `templates/engineering/safety-reliability/mra` | HW | pre-Milestone C |
| `templates/engineering/sustainment/cpcp` | SE | Milestone B |
| `templates/engineering/tdp/iuid-plan` | CDM | Milestone C / production |
| `templates/mta/rapid-fielding-plan` | PM | MTA initiation (fielding path) |
| `templates/mta/transition-plan` | PM | before 5-year MTA limit |
| `templates/services/acq-strategy` | PM | services acquisition planning |
| `templates/uca/assessment-disposition` | PM | post-fielding assessment |
<!-- END GENERATED: contrib -->

### Sections you typically write

- **Acquisition Strategy** (`templates/core/as`): the product support
  strategy summary and sustainment contracting approach.
- **PWS/QASP/market research** (`templates/contracting/`): sustainment task
  statements, performance standards and surveillance methods for support
  contracts, and the industrial-base/repair-source portions of market
  research.
- **CARD and manpower estimate** (`templates/cost/card`,
  `templates/cost/manpower-estimate`): O&S cost drivers, maintenance concept
  assumptions, and manpower/maintenance workload inputs.
- **BCA** (`templates/cost/bca`): the product support alternatives and data
  underpinning support-strategy decisions (BFM owns the analysis).
- **HSI Plan and PESHE** (`templates/core/hsi-plan`, `templates/core/peshe`):
  maintainer-focused HSI content and hazardous-material/disposal
  considerations.
- **MRA and CPCP** (`templates/engineering/safety-reliability/`):
  supportability and corrosion-maintenance content for documents owned by
  HW and SE.
- **IUID plan** (`templates/engineering/tdp/iuid-plan`): item-management and
  serialized-tracking requirements (CDM owns).
- **MTA rapid fielding and transition plans** (`templates/mta/`): the
  sustainment reality check — who supports the fielded prototype and with
  what money.

## Documents you review or sign

<!-- BEGIN GENERATED: review -->
| Template | Owner | When |
|---|---|---|
<!-- END GENERATED: review -->

The RACI assigns this role no repo-tracked reviewer rows: within the library,
sustainment documents route to the PM and CE for review, and your formal
review authority is exercised through Component logistics channels
(independent logistics assessments, DSOR boards, provisioning conferences) —
all Component-dependent. Informally, review every design and contracting
document for the same thing: does it protect the support strategy — data
rights for organic repair, reliability values the O&S estimate assumed, and
CDRLs for the technical data sustainment needs.

## Lifecycle timeline

Ordered for MCA; MTA/SWP compressions at the end.

1. **Pre-Milestone A:** contribute the sustainment view to the AS and market
   research; get supportability design drivers (reliability, maintainability,
   diagnostics) into early requirements — this is the cheapest sustainment
   money the program will ever spend.
2. **Milestone A:** AS product-support section done; start the LCSP skeleton
   and the maintenance-concept assumptions the CARD needs.
3. **Pre-Milestone B:** LCSP v1 is the big push. Start the CLA/DSOR
   determination early — board lead times are long and the LCSP checklist
   requires the determination documented. DMSMS plan
   (`templates/engineering/sustainment/dmsms`) and CPCP contributions in
   parallel. Feed the manpower estimate.
4. **Milestone B:** LCSP approved; CLA/DSOR positioned; data-rights position
   (with the [Contracting Officer](ko.md)) locked into the RFP so the
   maintenance and competition strategy is buyable.
5. **EMD:** LORA (`templates/engineering/sustainment/lora`) as design data
   matures — after FMECA/R&M predictions stabilize, before maintenance-plan
   and provisioning commitments. Contribute to PRR.
6. **Pre-Milestone C:** LCSP update; MRA contributions; packaging data
   (`templates/engineering/tdp/packaging`) as the TDP assembles; DSOR
   finalized for depot standup.
7. **Milestone C / fielding:** training plan
   (`templates/engineering/sustainment/training-plan`) approved for fielding;
   IUID plan support; independent logistics assessment findings
   dispositioned in the LCSP update.
8. **Sustainment:** LCSP updates each milestone/review; DMSMS management
   continuous; demil/disposal plan
   (`templates/engineering/sustainment/demil-disposal`) from C onward.

**MTA:** the LCSP applies (pathways MCA MTA) but scoped to the rapid-fielding
objective; the rapid fielding plan and transition plan carry the sustainment
argument you would normally spread across milestones — write the transition
plan's sustainment section as if it were a mini-LCSP. **SWP:** no LCSP of
record in this library's mapping; sustainment rides the product roadmap and
value assessment (PM/SW-owned) — your leverage is in the user agreement and
support environment.

## Workflows

### LCSP (`templates/core/lcsp`)

1. Copy `templates/core/lcsp`; fill the metadata block; the template's
   guidance boxes cover section content per the current ASD(Sustainment)
   outline.
2. Build the twelve-IPS-element status first — each with owner and funding
   status — then the sustainment metrics traced to the Sustainment KPP and
   the O&S estimate (BFM supplies the estimate).
3. Task contributors: CE (design-interface and reliability content), BFM
   (O&S cost), PM (strategy alignment).
4. Reconcile against the AS, SEP, TEMP, and manpower estimate — the checklist
   tests this consistency explicitly.
5. `make one T=templates/core/lcsp`; compile with `final`; signature routing
   PM and CE per the RACI, then the Component approval chain (ILA
   disposition attached).

### LORA (`templates/engineering/sustainment/lora`)

1. Copy `templates/engineering/sustainment/lora`; fill metadata.
2. Pull failure rates from the current R&M prediction/FMECA baseline (SE
   lead); document cost factors and model version; archive inputs for
   reproducibility.
3. Document non-economic screening for every mandated decision (including
   core); run sensitivity on dominant cost drivers and flag fragile
   decisions.
4. One decision row per candidate with basis stated; reconcile decisions
   with the maintenance plan, LCSP, and DSOR submissions before release.
5. `make one T=templates/engineering/sustainment/lora` with `final`; CE
   reviews per the RACI.

### DMSMS plan (`templates/engineering/sustainment/dmsms`)

1. Copy `templates/engineering/sustainment/dmsms`; fill metadata.
2. Coordinate the parts-list and monitoring scope with HW and CDM (the
   contributors of record); tie case-resolution funding to the POM position.
3. `make one T=templates/engineering/sustainment/dmsms` with `final`; CE
   reviews; keep the plan current from Milestone B onward — it is a living
   document, not a milestone artifact.

## Quality bar

Most-rejected findings on PSM-owned documents:

- IPS elements listed without an owner or funding status (LCSP).
- Sustainment metrics that do not trace to the Sustainment KPP or the O&S
  estimate.
- Core logistics determination or DSOR missing, stale, or inconsistent with
  the maintenance plan.
- Data-rights position that cannot support the stated maintenance and
  competition strategy.
- LCSP inconsistent with the AS, SEP, TEMP, or manpower estimate.
- Independent logistics assessment findings not dispositioned.
- LORA failure rates that do not trace to the current R&M/FMECA baseline.
- LORA economic results without sensitivity analysis; fragile decisions
  unflagged; model inputs not archived.
- Non-economic screening (including core) undocumented.
- Training plan drafted in the neutral format when the Component directs
  STRAP/NTSP or equivalent.

## Handoffs

**Inputs you need:**

- [Chief Engineer](ce.md): design data, reliability allocations, and the
  configuration baseline your analyses depend on.
- SE lead: FMECA and R&M predictions (LORA inputs), PESHE/hazmat data
  (demil/disposal).
- [Contracting Officer](ko.md): data-rights assertions and CDRL structure —
  your organic-support strategy dies without the technical data.
- BFM: O&S cost estimate, BCA analysis, manpower estimate coordination.
- [T&E Lead](te.md): R&M test results that validate (or break) the
  sustainment metrics.
- [Program Manager](pm.md): funding position and strategy constraints.

**Consumers of your outputs:** the [PM](pm.md) (LCSP at every milestone;
sustainment sections of the AS), the [KO](ko.md) (PWS/QASP content and
provisioning/data requirements for support contracts), the BFM (maintenance
concept driving the O&S estimate), and Component depots and training
commands (DSOR, training plan).

**Meetings that carry the handoffs:** the product support/sustainment IPT
(LCSP and IPS element status), Component DSOR board and ILA events, the
CE's design reviews (supportability entry criteria at PDR/CDR/PRR), and the
PM's battle rhythm (DMSMS and sustainment-metric status).
