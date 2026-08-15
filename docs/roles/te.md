# Test & Evaluation Lead — template guide

**Role snapshot.** The T&E Lead owns the program's evaluation story: the TEMP,
the test planning/execution/reporting documents, and the Test Readiness
Review. Under DoWI 5000.89 you integrate developmental and operational test
into a single evaluation framework and coordinate the cyber T&E thread
(CTT → CVI → ACD) with the [Cybersecurity Lead](cy.md). DAWIA alignment:
Test and Evaluation functional area.

*Map this to your organization.* Titles vary (T&E Lead, Chief Developmental
Tester, Test Manager). Two authorities are strongly Component-dependent: the
operational test agency (OTA) is independent of the program and must concur
with the TEMP, and DOT&E approval applies only to oversight-listed programs.
The lead developmental test organization designation and safety-release
authority also follow Component test policy — identify both before drafting
the TEMP resource sections.

## Documents you own

You own the TEMP, the verification document set, and the TRR package.

<!-- BEGIN GENERATED: own -->
| Template | Contributors | When | Pathways |
|---|---|---|---|
| `templates/briefings/desk-cards/te` | PA | reference card (generated from raci.csv) | all |
| `templates/core/temp` | CE CY PM | Milestone B; updated each phase | MCA MTA |
| `templates/engineering/reviews/trr` | CE SW | Test Readiness Review | all |
| `templates/engineering/verification/test-plan` | CE SW HW CY | pre-TRR | all |
| `templates/engineering/verification/test-procedure` | SW HW | pre-TRR | all |
| `templates/engineering/verification/test-report` |  | post-test | all |
<!-- END GENERATED: own -->

Ownership notes. The **TEMP** (`templates/core/temp`) is TE-owned but
PM-signed and CE-coordinated (see the reviewer column) — owning it means
building the evaluation framework and integrated schedule, then carrying it
through OTA concurrence and (for oversight programs) DOT&E coordination; the
signature chain outside the program is longer than the writing time. The
**TRR package** (`templates/engineering/reviews/trr`) is the one technical
review you own rather than the CE; its exit signature is the authorization to
start test, so the safety-release path and procedure-to-requirement audit are
yours to evidence. **Test reports** (`templates/engineering/verification/test-report`)
are the only template in the library with no contributors: the report is your
independent record of what happened, reviewed but not co-written.

## Documents you contribute to

You write the verification and test-scope content of documents across every
track.

<!-- BEGIN GENERATED: contrib -->
| Template | Owner | When |
|---|---|---|
| `templates/contracting/pws` | KO | solicitation development |
| `templates/contracting/qasp` | KO | contract award |
| `templates/contracting/sow` | KO | solicitation development |
| `templates/core/conops` | PM | pre-Milestone A (sponsor-owned; PMO-drafted) |
| `templates/core/de-ms-plan` | CE | Milestone A |
| `templates/core/hsi-plan` | SE | Milestone B |
| `templates/core/isp` | CE | Milestone B |
| `templates/core/lmdp` | PM | Milestone B (Component intel-dependent) |
| `templates/core/rio` | PM | Milestone A; then continuous |
| `templates/core/sep` | CE | every milestone |
| `templates/core/ssra` | CE | Milestone B |
| `templates/cost/aoa-report` | BFM | pre-Milestone A |
| `templates/engineering/cyber/acd` | CY | adversarial DT&E per TEMP |
| `templates/engineering/cyber/ctt-report` | CY | early DT&E (mission-based cyber risk) |
| `templates/engineering/cyber/cvi` | CY | cooperative vulnerability DT&E |
| `templates/engineering/cyber/sap` | CY | pre-assessment |
| `templates/engineering/cyber/sar` | CY | assessment complete |
| `templates/engineering/cyber/temp-cyber-annex` | CY | with TEMP |
| `templates/engineering/design/srs` | SW | SRR through PDR |
| `templates/engineering/reviews/cdr` | CE | Critical Design Review |
| `templates/engineering/reviews/pdr` | CE | Preliminary Design Review |
| `templates/engineering/reviews/sfr` | CE | System Functional Review |
| `templates/engineering/reviews/srr` | CE | System Requirements Review |
| `templates/engineering/reviews/svr` | CE | System Verification Review / FCA |
| `templates/engineering/safety-reliability/shra` | SE | continuous per MIL-STD-882E |
| `templates/engineering/software/std` | SW | pre-test execution |
| `templates/engineering/software/stp` | SW | pre-software qualification |
| `templates/engineering/software/str` | SW | post-test |
| `templates/engineering/specs/sss` | CE | SFR (functional baseline) |
| `templates/engineering/sustainment/training-plan` | PSM | Milestone C / fielding |
| `templates/engineering/tdp/qap` | HW | CDR onward |
| `templates/engineering/verification/vcrm` | CE | SFR onward (living document) |
| `templates/mta/rapid-prototyping-plan` | PM | MTA initiation (prototyping path) |
| `templates/uca/assessment-disposition` | PM | post-fielding assessment |
<!-- END GENERATED: contrib -->

### Sections you typically write

- **SEP** (`templates/core/sep`): the verification and validation planning
  sections and the T&E entries in the technical review criteria.
- **SOW/PWS/QASP** (`templates/contracting/`): contractor test tasks, test
  data deliverables (test plans/procedures/reports on the CDRL), and the
  surveillance methods for test-related performance standards.
- **Cyber T&E documents** (`templates/engineering/cyber/ctt-report`, `cvi`,
  `acd`, `sap`, `sar`, `temp-cyber-annex`): test-infrastructure, scheduling,
  and event-integration content — the CY lead owns them; you make them
  executable inside the integrated test schedule.
- **VCRM** (`templates/engineering/verification/vcrm`): status updates from
  test results; the CE owns the matrix.
- **Software test documents** (`templates/engineering/software/stp`, `std`,
  `str`): government test-integration content, and you are the named reviewer.
- **SSS** (`templates/engineering/specs/sss`): Section 4 verification methods
  — argue for testable requirements while they are still cheap to fix.
- **CONOPS, RIO, AoA report**: operational-realism, test-risk, and
  evaluation-criteria content.

## Documents you review or sign

<!-- BEGIN GENERATED: review -->
| Template | Owner | When |
|---|---|---|
| `templates/engineering/software/std` | SW | pre-test execution |
| `templates/engineering/software/stp` | SW | pre-software qualification |
| `templates/engineering/software/str` | SW | post-test |
<!-- END GENERATED: review -->

Review standard: for the software test set (STP/STD/STR) you review as the
government's test authority — does the software test scope integrate with the
system-level plan, are the procedures executable as written, and do reported
results support the pass/fail claims. Everywhere else your leverage is as
contributor: enforce that any document promising verification names an event,
a resource, and a criterion. Note the TRR exit signature: signing it
authorizes test start against the briefed safety release — treat it as a
personal certification, not a formality.

## Lifecycle timeline

Ordered for MCA; MTA/SWP compressions at the end.

1. **Pre-Milestone A:** contribute evaluation criteria to the AoA report and
   test considerations to the CONOPS. Start the TEMP evaluation framework
   *before requirements finalize* — an early framework shapes testable
   requirements; a late one inherits untestable ones.
2. **Milestone A–SRR:** write SEP verification sections with the
   [Chief Engineer](ce.md); influence SSS Section 4 methods at SRR.
3. **Pre-Milestone B:** TEMP v1 through OTA concurrence and DOT&E
   coordination (oversight programs) — start the coordination cycle at least
   two quarters before the milestone. Coordinate the cyber annex
   (`templates/engineering/cyber/temp-cyber-annex`) with the CY lead; the
   TEMP checklist requires it attached or referenced. Support the CTT.
4. **Milestone B:** TEMP approved; resource tables reconciled with budget
   exhibits.
5. **EMD:** test plans (`templates/engineering/verification/test-plan`) per
   event, procedures before each TRR, CVI events per the cyber annex.
   Feed every test report back into the CE's VCRM.
6. **TRR** (`templates/engineering/reviews/trr`): package distributed on the
   template's timeline; safety release briefed; exit authorization signed.
7. **Test execution → SVR:** test reports close VCRM rows; you contribute the
   verification-evidence summary to the CE's SVR/FCA package. ACD events
   before the operational test window.
8. **Milestone C / IOT&E:** TEMP update for the production/deployment phase;
   support OTA execution; LFT&E strategy dispositioned or waiver documented.
9. **Fielding/sustainment:** TEMP updates each phase; regression/FOT&E
   planning; training-plan and UCA assessment contributions.

**MTA:** the TEMP applies (pathways MCA MTA) but is scoped to the prototype
or fielding objective, and the timeline collapses — draft the TEMP and cyber
annex concurrently with the MTA acquisition strategy, not after it.
**SWP:** no TEMP of record; your effort shifts to the STP/STD/STR cycle and
the cyber annex (which SWP retains), with continuous test integrated into
each release.

## Workflows

### TEMP (`templates/core/temp`)

1. Copy `templates/core/temp`; fill the metadata block; set the pathway class
   option (`mca`/`mta`).
2. Build the evaluation framework first: every KPP/KSA mapped to a test event
   and the decision it supports (the checklist's core item).
3. Task contributors: CE (system description, technical parameters), CY
   (cyber annex — keep it in `templates/engineering/cyber/temp-cyber-annex`
   and reference it), PM (decision linkage, funding).
4. Reconcile the resource table against budget exhibits; flag shortfalls
   explicitly rather than hiding them.
5. `make one T=templates/core/temp`; compile with `final` for coordination.
6. Signature routing: your signature, PM, then OTA concurrence and
   DOT&E/Component approval per oversight status — build the `\AddSignature`
   list to match your Component's TEMP signature page.

### Test plan (`templates/engineering/verification/test-plan`)

1. Copy the directory per test event (keep one directory per event); fill
   metadata; cite the TEMP and governing spec/VCRM versions in the
   references.
2. Trace every objective to VCRM requirement rows; success and entry/exit
   criteria quantitative wherever possible.
3. Confirm resources or show request status and need date; identify the
   safety-release path and schedule it before test start.
4. `make one T=templates/engineering/verification/test-plan` with `final`;
   CE and PM review per the RACI.

### TRR package (`templates/engineering/reviews/trr`)

1. Copy `templates/engineering/reviews/trr` ~4 weeks before the review.
2. Status the entry-criteria table with links to evidence (approved test
   plan, procedures, safety release, VCRM traceability audit).
3. Distribute the compiled package the stated working days ahead; brief
   safety-release conditions to the full test team.
4. Disposition exit criteria in the same document; obtain the authorization
   signature (PM and CE are the named reviewers), then start test.

## Quality bar

Most-rejected findings on TE-owned documents:

- KPP/KSA with no mapped test event or no decision supported (TEMP).
- Cyber annex missing, or its events absent from the TEMP integrated
  schedule.
- OTA concurrence not obtained; DOT&E coordination skipped on an oversight
  program.
- TEMP resource tables that disagree with budget exhibits, with shortfalls
  unflagged.
- LFT&E statute unaddressed and no approved waiver documented.
- Test-plan objectives that trace to no VCRM row.
- Entry/exit and success criteria that are qualitative where a number exists.
- Safety release path unidentified or scheduled after test start.
- TRR entry criteria statused without linked evidence artifacts.
- Test reports whose status values were never reconciled into the VCRM.

## Handoffs

**Inputs you need:**

- [Chief Engineer](ce.md): baselined specs with Section 4 methods; the VCRM;
  review-package schedules that set your TRR dates.
- [Cybersecurity Lead](cy.md): the TEMP cyber annex, CTT results shaping test
  priorities, CVI/ACD event requirements.
- [Program Manager](pm.md): decision points the evaluation framework must
  support; test funding position.
- SW lead: STP/STD/STR drafts and software builds with SVDs before each test
  window.
- [Contracting Officer](ko.md): CDRL-delivered contractor test documents.

**Consumers of your outputs:** the [CE](ce.md) (test reports close VCRM rows
and feed SVR), the [PM](pm.md) (test results at decision reviews), the
[CY](cy.md) lead (CVI/ACD results feed the SAR and POA&M), the OTA
(integrated test data), and the [PSM](psm.md) (R&M test data for LORA and
sustainment metrics).

**Meetings that carry the handoffs:** the T&E WIPT (TEMP coordination, OTA
concurrence), the Cyber Working Group with CY (annex and event scheduling),
TRRs, and the CE's technical review board (VCRM status, verification
evidence).
