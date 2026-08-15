# Software Lead — template guide

**Role snapshot.** The Software Lead (SW) owns the software development
documentation chain — plan (SDP), requirements (SRS), architecture and design
(SAD/SDD), test set (STP/STD/STR), and release description (SVD) — plus the
Product Roadmap on the Software Acquisition Pathway. On MCA/MTA these ride the
DID-based CDRL system; on SWP the same artifacts back a continuous cadence and
the cATO/SBOM evidence stream. DAWIA alignment: Engineering and Technical
Management (software engineering). *Map this to your organization:* on
contractor-developed programs your team *evaluates* these deliverables rather
than writing them — the quality bar below is your acceptance checklist; in a
government software factory you author them directly. Component-dependent
flags: cATO evidence ownership sits with the [CY lead](cy.md) per `raci.csv`
(you contribute the SBOM and pipeline evidence); some organizations put the
SBOM under the software factory outright.

## Documents you own

You own the software lifecycle document chain from plan through release, and
the SWP roadmap.

<!-- BEGIN GENERATED: own -->
| Template | Contributors | When | Pathways |
|---|---|---|---|
| `templates/engineering/design/sad` | CE CY | pre-PDR | MCA SWP |
| `templates/engineering/design/sdd` | CY | CDR | all |
| `templates/engineering/design/srs` | CE TE CY | SRR through PDR | all |
| `templates/engineering/software/sdp` | CE CDM CY | pre-SRR / contract start | all |
| `templates/engineering/software/std` | TE | pre-test execution | all |
| `templates/engineering/software/stp` | TE CY | pre-software qualification | all |
| `templates/engineering/software/str` | TE | post-test | all |
| `templates/engineering/software/svd` | CDM | each software release | all |
| `templates/swp/roadmap` | PM | continuous (each planning increment) | SWP |
<!-- END GENERATED: own -->

The SDP comes first — it is the promise every later document keeps (builds,
standards, CM, SQA), so reviewers read the STP and SVD against it. The SRS is
the contract between you, the [CE](ce.md)'s system spec, and the
[TE lead](te.md)'s verification program: it is built on `dodacqspec.cls` so
every requirement gets a stable auto-ID that the VCRM can cite. The SVD
recurs with every release — on SWP that can be weekly, so script its inputs
(inventory, checksums, PR queries) rather than hand-writing them.

## Documents you contribute to

<!-- BEGIN GENERATED: contrib -->
| Template | Owner | When |
|---|---|---|
| `templates/core/de-ms-plan` | CE | Milestone A |
| `templates/core/isp` | CE | Milestone B |
| `templates/core/ppp` | PPL | every milestone and major review |
| `templates/core/sep` | CE | every milestone |
| `templates/core/tra-report` | CE | Milestone B (statutory for MDAPs) |
| `templates/cost/card` | BFM | each milestone estimate cycle |
| `templates/dbs/cip` | PM | BCAC phase gates |
| `templates/engineering/cyber/cato-sbom` | CY | continuous (per release) |
| `templates/engineering/cyber/conmon` | CY | post-ATO continuous |
| `templates/engineering/cyber/poam` | CY | continuous after assessment |
| `templates/engineering/cyber/ssp` | CY | Milestone B / pre-ATO |
| `templates/engineering/design/trade-study` | CE | as needed (design decisions) |
| `templates/engineering/interfaces/icd` | CE | PDR/CDR |
| `templates/engineering/interfaces/irs` | CE | SRR through PDR |
| `templates/engineering/reviews/cdr` | CE | Critical Design Review |
| `templates/engineering/reviews/pdr` | CE | Preliminary Design Review |
| `templates/engineering/reviews/sfr` | CE | System Functional Review |
| `templates/engineering/reviews/srr` | CE | System Requirements Review |
| `templates/engineering/reviews/trr` | TE | Test Readiness Review |
| `templates/engineering/safety-reliability/fmeca` | SE | PDR/CDR |
| `templates/engineering/safety-reliability/rm-report` | SE | PDR/CDR; updated with test data |
| `templates/engineering/safety-reliability/shra` | SE | continuous per MIL-STD-882E |
| `templates/engineering/safety-reliability/tpm-report` | CE | recurring (program battle rhythm) |
| `templates/engineering/specs/item-spec` | CE | PDR/CDR (allocated/product baseline) |
| `templates/engineering/specs/sss` | CE | SFR (functional baseline) |
| `templates/engineering/tdp/tdp-index` | CDM | CDR through PCA |
| `templates/engineering/verification/test-plan` | TE | pre-TRR |
| `templates/engineering/verification/test-procedure` | TE | pre-TRR |
| `templates/swp/acq-strategy` | PM | SWP planning phase |
| `templates/swp/cns` | PM | SWP start |
| `templates/swp/user-agreement` | PM | SWP planning phase |
| `templates/swp/value-assessment` | PM | annual |
<!-- END GENERATED: contrib -->

### Which sections you write

- **SEP / DE-M&S plan / ISP** (`templates/core/sep`, `de-ms-plan`, `isp`):
  software engineering approach, development environments and pipelines, and
  data-exchange/interoperability content for the [CE](ce.md).
- **TRA report** (`templates/core/tra-report`): software critical-technology
  maturity evidence.
- **CARD** (`templates/cost/card`): software sizing (SLOC/story-point basis),
  reuse assumptions, and staffing drivers for the [BFM](bfm.md).
- **PPP** (`templates/core/ppp`): software assurance content — development
  environment protections, vulnerability management — for the [PPL](ppl.md).
- **Cyber set** (`templates/engineering/cyber/ssp`, `poam`, `conmon`,
  `cato-sbom`): software inventory for the SSP, remediation actions for the
  POA&M, pipeline telemetry for ConMon, and the SBOM plus build-provenance
  evidence for the cATO package — all [CY](cy.md)-owned.
- **Specs and interfaces** (`templates/engineering/specs/sss`, `item-spec`,
  `templates/engineering/interfaces/icd`, `irs`): software requirement and
  message/protocol content in [CE](ce.md)-owned documents.
- **Review packages** (`templates/engineering/reviews/srr|sfr|pdr|cdr|trr`):
  software design status, build/test metrics, and defect burndown.
- **Safety/reliability** (`templates/engineering/safety-reliability/fmeca`,
  `rm-report`, `shra`): software failure modes and software safety
  criticality for the [SE lead](se.md).
- **Verification** (`templates/engineering/verification/test-plan`,
  `test-procedure`): software test items for the [TE lead](te.md);
  `templates/engineering/tdp/tdp-index`: software items in the
  [CDM](cdm.md)'s TDP.
- **SWP pathway set** (`templates/swp/acq-strategy`, `cns`, `user-agreement`,
  `value-assessment`): the technical approach, capability decomposition, and
  delivered-value evidence in these [PM](pm.md)-owned artifacts.

## Documents you review or sign

<!-- BEGIN GENERATED: review -->
| Template | Owner | When |
|---|---|---|
<!-- END GENERATED: review -->

An empty table is expected — `raci.csv` gives SW no formal review seat; the
[CE](ce.md), [TE](te.md), and [CDM](cdm.md) review your documents instead.
Hold your own outputs to their standards before routing: DID conformance as
tailored in the CDRL, requirement testability, and CM-tag consistency.

## Lifecycle timeline (MCA fully; SWP where noted)

1. **Pre-SRR / contract start:** SDP (`templates/engineering/software/sdp`)
   first — before the first build, not after. On SWP, contribute to the CNS
   and user agreement, and stand up the roadmap (`templates/swp/roadmap`).
2. **SRR → PDR:** SRS (`templates/engineering/design/srs`) matured; SAD
   (`templates/engineering/design/sad`) before PDR. Sequencing advice: start
   the SRS before the system spec is signed — draft against the evolving SSS
   and reconcile at baseline, or PDR arrives with unallocated requirements.
3. **PDR → CDR:** SDD (`templates/engineering/design/sdd`) to build-to
   detail; STP (`templates/engineering/software/stp`) drafted with the
   [TE lead](te.md) before qualification planning locks.
4. **Pre-test → post-test:** STD (`templates/engineering/software/std`)
   before execution; STR (`templates/engineering/software/str`) after; both
   TE-reviewed.
5. **Each release:** SVD (`templates/engineering/software/svd`) with every
   delivery; SBOM and pipeline evidence to the [CY lead](cy.md)'s cATO
   package (`templates/engineering/cyber/cato-sbom`).
6. **SWP cadence:** roadmap refreshed each planning increment; value
   assessment input annually; the SVD/SBOM pair is per-release and should be
   pipeline-generated.
7. **MTA:** the same chain compressed — the SDP and STP carry most of the
   tailoring load; document what you cut and why.

## Workflows

### SRS with `\req`/`\reqref` on `dodacqspec` (`templates/engineering/design/srs`)

1. Copy the directory. The template uses
   `\documentclass[mca]{dodacqspec}` with `\ReqPrefix{SRS}` — every
   `\req[key]{The CSCI shall ...}` gets an auto-ID (SRS-0010, SRS-0020, ...,
   increments of 10). Never hard-code requirement numbers.
2. Give every requirement a stable `[key]` and cite it elsewhere with
   `\reqref{key}` — the [CE](ce.md)'s VCRM
   (`templates/engineering/verification/vcrm`) cites these IDs, so keys are
   your traceability currency. Use the `\vmI \vmA \vmD \vmT`
   verification-method abbreviations in Section 4.
3. Keep each requirement singular and testable with values and units;
   coordinate safety requirements with the [SE lead](se.md) and security
   requirements with the [CY lead](cy.md).
4. Mark inapplicable DI-IPSC-81433 paragraphs "N/A" — do not delete them.
5. `make one T=templates/engineering/design/srs`; compile with `final`;
   route to CE review.

### SDP (`templates/engineering/software/sdp`)

1. Copy, fill metadata, verify the outline against DI-IPSC-81427 as tailored
   in your CDRL.
2. Make every claim enforceable: each coding/process standard names the tool
   or review that enforces it; the CM section names actual boards,
   thresholds, and repositories (coordinate with the [CDM](cdm.md)); SQA
   independence and escalation are explicit.
3. Align the builds plan with the IMS and STP schedule; cover transition —
   including rebuild demonstration at the support site.
4. `make one T=templates/engineering/software/sdp`; CE reviews.

### SVD per release (`templates/engineering/software/svd`)

1. Copy once; regenerate per release. Inventory must match the delivered
   files exactly, with checksums; version identifiers match CM baseline
   tags.
2. Reconcile the changes-installed table with the PR/ECP databases and the
   known-problems table with open PRs for this build; installation
   instructions include verification and rollback.
3. Update `\DocVersion`, `\DocDate`, and `\ChangeRecord` every release;
   verify markings.
4. `make one T=templates/engineering/software/svd`; the [CDM](cdm.md)
   reviews and files it against the baseline. On SWP, emit the SBOM from the
   same build and hand both to the [CY lead](cy.md).

## Quality bar — most-rejected findings

- Requirements that are compound, untestable, or missing values/units;
  requirements absent from the VCRM or lacking a verification method.
- Hard-coded requirement numbers instead of `\req`/`\reqref`, breaking
  traceability when the document renumbers.
- DID paragraphs deleted rather than marked inapplicable; content never
  verified against the DID as tailored in the CDRL.
- SDP standards with no named enforcing tool or review; CM section naming
  notional boards and repositories instead of real ones.
- STP/STD schedules inconsistent with the SDP builds plan and IMS.
- SVD inventory that doesn't match delivered media, versions that don't
  match CM tags, or known-problems tables unreconciled with open PRs.
- SAD stakeholder concerns with no covering viewpoint; undocumented
  inter-view inconsistencies; empty decision log.
- SBOM that doesn't correspond to the delivered build, or missing
  per-release regeneration.
- Missing distribution statements/markings on any of the above — check with
  the [PPL](ppl.md).

## Handoffs

- **From the [Chief Engineer](ce.md):** SSS allocations and ICD/IRS
  definitions feeding the SRS — carried at SRR/SFR working sessions.
  **To the CE:** `\req` keys and IDs for the VCRM, SAD/SDD for review, and
  review-package software sections.
- **To/from the [TE lead](te.md):** STP/STD/STR coordination — TE reviews
  all three; software test items into TE's test plan. Carried at TRR
  planning and post-test scrubs.
- **To the [CY lead](cy.md):** software inventory (SSP), remediation actions
  (POA&M), SBOM and pipeline evidence (cATO) — carried at the cyber working
  group and each release sync.
- **To the [CDM](cdm.md):** SVDs, baseline tags, and software items for the
  TDP index — carried at the CCB. **From the CDM:** CM plan constraints your
  SDP CM section must honor.
- **To the [SE lead](se.md):** software failure modes and safety-critical
  function lists — carried at the safety working group.
- **To the [BFM](bfm.md):** software sizing and basis for the CARD, at
  estimate-cycle kickoffs.
- **To the [PM](pm.md):** roadmap and value-assessment evidence on the SWP
  cadence review.
