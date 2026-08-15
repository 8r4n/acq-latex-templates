# Contracting Officer / Specialist + COR — template guide

**Role snapshot.** The KO holds the warrant: only the contracting officer can
obligate the Government, and every document in `templates/contracting/` exists
to make a contract action defensible under the FAR/DFARS. This guide covers
the KO, the contract specialist who drafts, and the COR who administers
surveillance under a delegation letter. In the AAF, contracting runs as a
parallel track to every pathway — pre-solicitation planning, solicitation
development, award, and administration. DAWIA alignment: Contracting
functional area (plus the COR certification track under the DoW COR
Handbook).

*Map this to your organization.* The KO usually sits in a contracting
activity outside the program office, supporting the PM — approval thresholds
and formats are the most locally-variable part of this library (the
acquisition plan checklist itself warns that DFARS 207.103 delegations vary
by Component). Head-of-contracting-activity approvals, J&A approval levels by
dollar value, and clearance/peer-review gates all follow your local
supplement. Source-selection documents become source-selection-sensitive the
moment they are populated (FAR 3.104) — handle the SSP template accordingly.

## Documents you own

You own the contracting suite plus the data-rights matrix.

<!-- BEGIN GENERATED: own -->
| Template | Contributors | When | Pathways |
|---|---|---|---|
| `templates/briefings/desk-cards/ko` | PA | reference card (generated from raci.csv) | all |
| `templates/contracting/acq-plan` | PM BFM | pre-solicitation | all |
| `templates/contracting/df-memo` | PM | per contract action | all |
| `templates/contracting/ja` | PM CE | pre-award (other than full and open) | all |
| `templates/contracting/market-research` | PM CE PSM | pre-solicitation | all |
| `templates/contracting/pws` | CE PSM TE | solicitation development | all |
| `templates/contracting/qasp` | PSM TE | contract award | all |
| `templates/contracting/rfi` | PM CE | market research | all |
| `templates/contracting/rfp-lm` | PM CE BFM | solicitation development | all |
| `templates/contracting/soo` | PM CE | solicitation development | all |
| `templates/contracting/sow` | CE CDM TE | solicitation development | all |
| `templates/contracting/ssp` | PM CE BFM | pre-RFP release | all |
| `templates/engineering/tdp/rights-matrix` | CDM PM | proposal evaluation / TDP delivery | all |
<!-- END GENERATED: own -->

Ownership notes. The **SOW** (`templates/contracting/sow`) is the trickiest
ownership split in the library: the CE, TE, and CDM write the task content,
but you own the MIL-HDBK-245E discipline — tasks only in Section 3, one task
per paragraph, every data-generating task citing a CDRL and DID, and no
specifications or deliverable formats embedded in SOW text. The
**data-rights matrix** (`templates/engineering/tdp/rights-matrix`) is
KO-owned even though it lives in the TDP tree, because it is the DFARS
252.227-7017 assertion attachment — a contract document whose legends must
match the clause wording exactly. The **J&A** and **D&F**
(`templates/contracting/ja`, `df-memo`) carry personal warrant
accountability: contributors supply facts; the determinations are yours.

## Documents you contribute to

You contribute the contract-feasibility and data-rights view to program
strategy documents.

<!-- BEGIN GENERATED: contrib -->
| Template | Owner | When |
|---|---|---|
| `templates/core/as` | PM | Milestone A; updated each milestone |
| `templates/core/data-mgmt-strategy` | CDM | Milestone A with IP Strategy |
| `templates/core/ip-strategy` | PM | Milestone A; updated each milestone |
| `templates/core/ppp` | PPL | every milestone and major review |
| `templates/cost/igce` | BFM | per contract action |
| `templates/engineering/tdp/mgmt-validation` | CDM | TDP delivery and validation |
| `templates/engineering/tdp/option-worksheet` | CDM | RFP development |
| `templates/mta/acq-strategy` | PM | MTA initiation |
| `templates/services/acq-strategy` | PM | services acquisition planning |
| `templates/swp/acq-strategy` | PM | SWP planning phase |
<!-- END GENERATED: contrib -->

### Sections you typically write

- **Acquisition Strategy** (`templates/core/as`): the contracting approach —
  contract types and incentives justified against risk, competition
  strategy, small business and industrial base considerations.
- **IP Strategy and Data Management Strategy** (`templates/core/ip-strategy`,
  `templates/core/data-mgmt-strategy`): license structures, DFARS
  252.227-7013/-7014 rights categories, and the negotiation approach; you
  are also the IP Strategy's named reviewer.
- **PPP** (`templates/core/ppp`): the contracting-vehicle and
  flowdown-clause content of supply chain risk management.
- **IGCE** (`templates/cost/igce`): review for pre-negotiation adequacy (BFM
  owns the estimate; you and the PM review).
- **TDP option worksheet and management/validation plan**
  (`templates/engineering/tdp/`): the CDRL tailoring and delivery/acceptance
  terms for technical data (CDM owns).
- **Pathway acquisition strategies** (`templates/mta/acq-strategy`,
  `templates/swp/acq-strategy`, `templates/services/acq-strategy`): the
  contracting approach section of each.

## Documents you review or sign

<!-- BEGIN GENERATED: review -->
| Template | Owner | When |
|---|---|---|
| `templates/core/as` | PM | Milestone A; updated each milestone |
| `templates/core/ip-strategy` | PM | Milestone A; updated each milestone |
| `templates/cost/igce` | BFM | per contract action |
| `templates/mta/acq-strategy` | PM | MTA initiation |
| `templates/services/acq-strategy` | PM | services acquisition planning |
<!-- END GENERATED: review -->

Review standard: you review as the warrant — is the action authorized, is the
file defensible in a protest, and does the program document commit the
Government to something no contract vehicle can deliver. On the AS and the
pathway strategies, your review certifies the contracting approach is
executable; on the IGCE, that it is adequate to support negotiation. The
COR's review lane is different: surveillance against the QASP within the
delegation letter's limits, never redirection of contractor work.

## Lifecycle timeline

Contracting cadence is per contract action rather than per milestone; the
sequence below repeats for each major action, keyed to the MCA frame.

1. **Market research first** (`templates/contracting/rfi`,
   `templates/contracting/market-research`): RFI/sources-sought, then the
   market research report — FAR Part 10 makes it the predicate for
   competition, commerciality, and small-business decisions downstream.
2. **Pre-solicitation planning** (`templates/contracting/acq-plan`): the
   acquisition plan per FAR 7.105, consistent with the PM's Acquisition
   Strategy; start the IP/data-rights position with CDM and the PM now —
   rights get more expensive every phase after this.
3. **Sole-source branch:** J&A (`templates/contracting/ja`) before award for
   other-than-full-and-open actions; D&F (`templates/contracting/df-memo`)
   per action as required.
4. **Solicitation development** (`templates/contracting/sow`, `soo`, `pws`,
   `rfp-lm`): the work statement (SOW for design/development, PWS for
   performance-based services, SOO when industry proposes the approach),
   Sections L&M, and the CDRL exhibit built task-by-task from the SOW
   cross-reference table. TDP option worksheet and rights matrix attach here.
5. **Pre-RFP release:** source selection plan (`templates/contracting/ssp`)
   approved before release; handle as source-selection-sensitive.
6. **Award:** QASP (`templates/contracting/qasp`) finalized with the COR
   delegation letter; IMP incorporated; rights-matrix assertions evaluated.
7. **Administration:** COR surveillance per the QASP; rights-matrix
   maintenance at each TDP delivery; D&Fs and modifications as the program
   changes.

**Pathway notes.** The contracting suite applies to *all* pathways (see the
pathways column) — MTA and SWP compress the program documents, not the FAR:
market research, planning, J&A, and source selection still run at full rigor
on a shorter clock, so start the acquisition-plan thread the day the pathway
decision is made. For services acquisitions, the PM's
`templates/services/acq-strategy` (DoWI 5000.74) frames your PWS/QASP work.

## Workflows

### SOW (`templates/contracting/sow`)

1. Copy `templates/contracting/sow`; fill the metadata block.
2. Collect task inputs from the [Chief Engineer](ce.md), [T&E Lead](te.md),
   and CDM; rewrite to the 245E discipline: three-section structure, tasks
   only in Section 3, every "shall" a contractor task in active voice, one
   task per 3.x paragraph.
3. Build the CDRL cross-reference as you go: every data-generating task cites
   a CDRL item and DID (verify DIDs current in ASSIST); the table must match
   the DD Form 1423 exhibit one-for-one.
4. Purge embedded specifications, data orders, and deliverable formats;
   Section 2 lists exactly the documents invoked by tasks, with revisions
   and order of precedence.
5. `make one T=templates/contracting/sow`; compile with the `final` class
   option for the solicitation copy; format review by the contracting
   officer completes the checklist.

### Acquisition plan (`templates/contracting/acq-plan`)

1. Copy `templates/contracting/acq-plan`; confirm the local AP format and
   approval thresholds first (DFARS 207.103 delegations vary by Component).
2. Address every FAR 7.105 topic or mark it not applicable with rationale;
   the template's guidance boxes cover topic content.
3. Reference a current market research report; reconcile the milestone table
   with the program IMS and Acquisition Strategy, and the funding table with
   current budget exhibits (PM and BFM inputs).
4. Complete small business specialist and legal coordination.
5. `make one T=templates/contracting/acq-plan` with `final`; route through
   the local AP approval chain; PM reviews per the RACI.

### Data-rights matrix (`templates/engineering/tdp/rights-matrix`)

1. Copy `templates/engineering/tdp/rights-matrix`; fill metadata.
2. Load the offeror's DFARS 252.227-7017 assertions at deliverable-item
   granularity — reject blanket claims; verify basis and category are
   internally consistent (mixed funding cannot yield limited rights) and the
   assertions list is signed by someone authorized to obligate the asserting
   party.
3. Map each asserted deliverable to the exact legend wording from the
   contract clause; compute GPR expiration dates (default five years from
   contract execution unless negotiated).
4. Sweep for restrictive legends on data the Government holds with unlimited
   rights; coordinate challenges with legal.
5. `make one T=templates/engineering/tdp/rights-matrix` with `final`; PM
   reviews; the matrix rides proposal evaluation and each TDP delivery.

## Quality bar

Most-rejected findings on KO-owned documents:

- SOW "shall" statements that are not contractor tasks, or multiple tasks
  buried in one paragraph.
- Data-generating SOW tasks with no CDRL/DID citation, or a cross-reference
  table that disagrees with the DD Form 1423 exhibit.
- Specifications, data orders, or deliverable formats embedded in SOW text.
- Section 2 documents never invoked by a task, or invoked documents missing
  from Section 2, or no order of precedence.
- FAR 7.105 topics skipped without a documented not-applicable rationale.
- Acquisition plan milestones or funding inconsistent with the IMS, AS, or
  budget exhibits.
- Blanket data-rights assertions; mixed-funding basis claimed as limited
  rights; legends that paraphrase the clause.
- QASP surveillance matrix that does not match the PWS Performance
  Requirements Summary one-for-one, or methods undefined in Section 3.
- COR duties assigned beyond the delegation letter.
- J&A citing an authority the facts do not support, or stale market research
  as the competition predicate.

## Handoffs

**Inputs you need:**

- [Program Manager](pm.md): requirement, funding, priority, and the approved
  Acquisition Strategy your plan must mirror.
- [Chief Engineer](ce.md): SOW technical tasks, specifications to attach,
  TDP requirements.
- [T&E Lead](te.md): test tasks and test-data CDRLs.
- [Product Support Manager](psm.md): sustainment tasks, PWS performance
  standards, provisioning and data needs.
- BFM: the IGCE for each action.
- CDM: TDP option worksheet inputs and the CDRL/data-management structure.

**Consumers of your outputs:** every role — the contract is where their
documents become enforceable. The [PSM](psm.md) depends on your data-rights
outcomes for the organic-support strategy; the [CE](ce.md) on CDRLs for
design data; the [TE](te.md) on contractor test deliverables; the COR
executes your QASP.

**Meetings that carry the handoffs:** the acquisition strategy panel /
contract review board (plan and J&A approvals), solicitation IPT sessions
with CE/TE/PSM (SOW and CDRL assembly), the source selection evaluation
board (SSP execution), and post-award COR/PM surveillance syncs against
the QASP.
