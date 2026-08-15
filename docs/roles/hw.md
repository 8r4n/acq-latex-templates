# Hardware Design Lead — template guide

**Role snapshot.** The Hardware Design Lead (HW) owns the physical design
evidence: the Hardware Design Description, the analysis reports that prove
margins, mass properties, manufacturing readiness, and the hardware-authored
elements of the Technical Data Package. The role peaks on MCA and MTA (design
reviews, TDP delivery, production ramp) and is lighter on SWP. DAWIA alignment:
Engineering and Technical Management. *Map this to your organization:* this may
be one lead over mechanical/electrical/structures IPTs, or several design leads
— each owning their slice of the same documents. Component-dependent flags:
FMECA and the R&M report are [SE](se.md)-owned per `raci.csv` with HW as
contributor — some organizations put FMECA under the design lead; if yours
does, keep the CSV assignment for the *document* and treat your worksheets as
contribution. Mass properties applies to vehicles/platforms; skip it where it
doesn't apply.

## Documents you own

You own the design-description, design-evidence, and hardware TDP-element
documents.

<!-- BEGIN GENERATED: own -->
| Template | Contributors | When | Pathways |
|---|---|---|---|
| `templates/engineering/design/analysis-report` | CE SE | PDR/CDR evidence | all |
| `templates/engineering/design/hdd` | CE CDM | PDR/CDR | all |
| `templates/engineering/design/mass-properties` | CE | CDR onward (vehicles) | MCA MTA |
| `templates/engineering/safety-reliability/mra` | PSM SE | pre-Milestone C | MCA MTA |
| `templates/engineering/tdp/associated-lists` | CDM | CDR through PCA | MCA MTA |
| `templates/engineering/tdp/qap` | SE TE | CDR onward | MCA MTA |
| `templates/engineering/tdp/scd` | CE CDM | CDR onward | MCA MTA |
<!-- END GENERATED: own -->

The HDD is your anchor deliverable at PDR/CDR; analysis reports are its
evidence base — every margin the HDD claims must cite one. The TDP elements
you own (QAP, SCD, associated lists) are contract deliverables under
MIL-STD-31000B: they ride the [CDM](cdm.md)'s index and delivery machinery,
so their revisions must track the drawings they verify. The MRA is your
pre-Milestone C gate product — start gathering thread evidence at CDR, not
when the milestone checklist turns red.

## Documents you contribute to

<!-- BEGIN GENERATED: contrib -->
| Template | Owner | When |
|---|---|---|
| `templates/core/ppp` | PPL | every milestone and major review |
| `templates/core/sep` | CE | every milestone |
| `templates/core/tra-report` | CE | Milestone B (statutory for MDAPs) |
| `templates/cost/card` | BFM | each milestone estimate cycle |
| `templates/engineering/cyber/ssp` | CY | Milestone B / pre-ATO |
| `templates/engineering/design/trade-study` | CE | as needed (design decisions) |
| `templates/engineering/interfaces/icd` | CE | PDR/CDR |
| `templates/engineering/interfaces/irs` | CE | SRR through PDR |
| `templates/engineering/reviews/cdr` | CE | Critical Design Review |
| `templates/engineering/reviews/pca` | CDM | Physical Configuration Audit |
| `templates/engineering/reviews/pdr` | CE | Preliminary Design Review |
| `templates/engineering/reviews/prr` | CE | Production Readiness Review |
| `templates/engineering/reviews/sfr` | CE | System Functional Review |
| `templates/engineering/reviews/srr` | CE | System Requirements Review |
| `templates/engineering/safety-reliability/fmeca` | SE | PDR/CDR |
| `templates/engineering/safety-reliability/rm-report` | SE | PDR/CDR; updated with test data |
| `templates/engineering/safety-reliability/shra` | SE | continuous per MIL-STD-882E |
| `templates/engineering/safety-reliability/tpm-report` | CE | recurring (program battle rhythm) |
| `templates/engineering/specs/item-spec` | CE | PDR/CDR (allocated/product baseline) |
| `templates/engineering/specs/sss` | CE | SFR (functional baseline) |
| `templates/engineering/sustainment/cpcp` | SE | Milestone B |
| `templates/engineering/sustainment/dmsms` | PSM | Milestone B onward |
| `templates/engineering/sustainment/lora` | PSM | EMD phase |
| `templates/engineering/tdp/binder` | CDM | TDP delivery events |
| `templates/engineering/tdp/iuid-plan` | CDM | Milestone C / production |
| `templates/engineering/tdp/mgmt-validation` | CDM | TDP delivery and validation |
| `templates/engineering/tdp/packaging` | PSM | production/fielding |
| `templates/engineering/tdp/tdp-index` | CDM | CDR through PCA |
| `templates/engineering/verification/test-plan` | TE | pre-TRR |
| `templates/engineering/verification/test-procedure` | TE | pre-TRR |
<!-- END GENERATED: contrib -->

### Which sections you write

- **SEP** (`templates/core/sep`): hardware design maturation, technical
  baseline, and manufacturing content of the [CE](ce.md)'s plan.
- **TRA report** (`templates/core/tra-report`): maturity evidence for
  hardware critical technologies.
- **CARD** (`templates/cost/card`): hardware technical description,
  quantities, and cost-driver parameters for the [BFM](bfm.md).
- **PPP** (`templates/core/ppp`): critical-component and parts-provenance
  input to the Criticality Analysis and SCRM appendices for the
  [PPL](ppl.md).
- **Specs and interfaces** (`templates/engineering/specs/sss`, `item-spec`,
  `templates/engineering/interfaces/icd`, `irs`): hardware requirement and
  interface content in [CE](ce.md)-owned documents.
- **Review packages** (`templates/engineering/reviews/srr|sfr|pdr|cdr|prr|pca`):
  the hardware design status, margin summaries, and open-item burndown.
- **Safety/reliability set** (`templates/engineering/safety-reliability/fmeca`,
  `rm-report`, `shra`): design data, failure-mode worksheets, and derating
  evidence for the [SE lead](se.md).
- **Sustainment set** (`templates/engineering/sustainment/cpcp`, `dmsms`,
  `lora`): materials/finishes content, parts lists, and repair-candidate
  data for the [SE](se.md) and [PSM](psm.md).
- **Other TDP elements** (`templates/engineering/tdp/binder`, `iuid-plan`,
  `mgmt-validation`, `packaging`, `tdp-index`): drawings, marking notes, and
  item data feeding [CDM](cdm.md)- and [PSM](psm.md)-owned documents.
- **Test plan/procedure** (`templates/engineering/verification/test-plan`,
  `test-procedure`): hardware test configurations and setups for the
  [TE lead](te.md).

## Documents you review or sign

<!-- BEGIN GENERATED: review -->
| Template | Owner | When |
|---|---|---|
<!-- END GENERATED: review -->

An empty table is expected — `raci.csv` gives HW no formal review seat. Your
gate is upstream: nothing claiming a hardware fact (spec value, mass number,
part revision) should reach a reviewer without having matched your released
design data first.

## Lifecycle timeline (MCA, with MTA notes)

1. **Pre-MS A → SRR/SFR:** contribute hardware feasibility and technology
   maturity to the CE's trade studies, SSS, and TRA; hardware content into
   SRR/SFR packages.
2. **Toward PDR:** preliminary HDD (`templates/engineering/design/hdd`);
   first analysis reports (`templates/engineering/design/analysis-report`)
   for the driving load cases; FMECA worksheets to the [SE lead](se.md).
   Sequencing advice: release analysis reports *before* the HDD sections
   that cite them — an HDD margin with a "TBD" reference is a PDR finding.
3. **Toward CDR:** HDD to build-to detail; mass properties reporting begins
   (`templates/engineering/design/mass-properties`) and recurs on the
   control-plan cadence; QAP (`templates/engineering/tdp/qap`) and SCD
   (`templates/engineering/tdp/scd`) drafted as drawings release; associated
   lists (`templates/engineering/tdp/associated-lists`) build with the
   drawing tree.
4. **CDR → TRR/SVR:** analysis reports updated for as-tested configuration;
   hardware test-procedure input to the [TE lead](te.md); TDP elements
   mature toward the delivery events on the [CDM](cdm.md)'s index.
5. **Pre-Milestone C:** MRA
   (`templates/engineering/safety-reliability/mra`) — every below-target MRL
   thread needs a funded action with a date; PRR hardware content.
6. **Production → PCA:** associated lists and QAP frozen to the audited
   configuration; support the [CDM](cdm.md)'s PCA package with as-built
   reconciliation.
7. **MTA:** same PDR/CDR/TDP arc compressed — the transition decision leans
   on your MRA and TDP maturity earlier than an MCA program would.

## Workflows

### HDD (`templates/engineering/design/hdd`)

1. Copy the directory; fill metadata; set the distribution statement with
   the [PPL](ppl.md) — hardware design detail is rarely Distribution A.
2. Build the assemblies table from the released drawing tree; every
   detailed-design subsection must correspond to a row in it.
3. Complete the derating table (waivers attached for exceedances) and the
   analysis cross-reference table — every claimed margin cites a released or
   statused analysis report.
4. Verify content against the DID as tailored in your CDRL.
5. `make one T=templates/engineering/design/hdd`; compile with `final`;
   deliver on the PDR/CDR data-item schedule.

### Mass properties report (`templates/engineering/design/mass-properties`)

1. Copy once, then rebuild each reporting cycle: state the configuration
   cutoff date and include all approved changes to that date.
2. Roll up by WBS to the level the CDRL tailors; check the roll-up sums to
   the status-summary totals.
3. Apply basis percentages (estimated/calculated/actual) and mass growth
   allowance per the control plan; update the history table and explain step
   changes; any negative margin cites a recovery plan.
4. `make one T=templates/engineering/design/mass-properties`; distribute per
   the CDRL.

### QAP (`templates/engineering/tdp/qap`)

1. Copy the directory; scope it to the drawings/specs it verifies and keep
   its revision tracking theirs.
2. Every verification row cites a real specification paragraph or drawing
   characteristic; every critical characteristic on the drawing appears with
   100% inspection; acceptance criteria carry units and tolerances.
3. Align sampling plans with the classification table and FAI scope with the
   contract quality clauses (coordinate with the [SE](se.md) and
   [TE](te.md) contributors).
4. `make one T=templates/engineering/tdp/qap`; hand to the [CDM](cdm.md) for
   the TDP index and delivery.

## Quality bar — most-rejected findings

- HDD assemblies table out of sync with the released drawing tree (stale
  part numbers or revision letters).
- Margins claimed in the HDD with no released analysis report behind them;
  derating exceedances without approved waivers.
- Mass properties report with no configuration cutoff date, WBS roll-ups
  that don't sum, or unexplained step changes in the history table.
- QAP rows citing nonexistent spec paragraphs; critical characteristics on
  the drawing missing from the QAP; subjective acceptance criteria without
  units/tolerances.
- QAP/SCD/associated-lists revisions that don't track the drawing revisions
  they verify or list.
- MRA with below-target threads and no funded, dated maturation actions; an
  overall MRL rosier than the lowest constraining thread.
- Nonstandard or limited-life parts undispositioned; content never checked
  against the DID as tailored in the CDRL.
- Manufacturing risks in the MRA absent from the program risk register.

## Handoffs

- **From the [Chief Engineer](ce.md):** allocated baseline, spec values, and
  ICD/IRS interface definitions — carried at technical reviews and the
  configuration control board. **To the CE:** analysis results, TPM inputs
  (mass, power, margin), and review-package hardware sections.
- **To the [SE lead](se.md):** design data, FMECA worksheets, derating and
  failure-rate evidence — carried at the reliability/safety working group.
  **From SE:** hazard-driven design constraints and reliability-critical
  characteristics for the QAP.
- **To the [CDM](cdm.md):** released drawings, SCDs, associated lists, and
  QAP for the TDP index and binder — carried at the CCB and TDP delivery
  reviews. **From the CDM:** numbering, revision, and marking rules.
- **To the [BFM](bfm.md):** hardware quantities and cost-driver parameters
  for the CARD, at estimate-cycle kickoffs.
- **To the [TE lead](te.md):** test-article configurations and hardware
  procedure content, at TRR planning.
- **To the [PPL](ppl.md):** parts provenance and critical-component data for
  the CA/SCRM appendices, at the program-protection working group.
- **To the [PSM](psm.md):** parts lists and repair-candidate data for
  DMSMS/LORA, at the sustainment IPT.
