# Cybersecurity Lead (ISSM/ISSE) — template guide

**Role snapshot.** The Cybersecurity Lead owns the RMF authorization package
(SSP, SAP, SAR, POA&M, ConMon strategy under DoWI 8510.01) and the cyber T&E
document set (CTT, CVI, ACD, TEMP cyber annex under DoWM 5000.103), and writes
the cybersecurity content of program documents owned by others — most notably
PPP Appendix C. DAWIA alignment: Engineering and Technical Management, with
DoW 8140 cyber workforce qualification for the ISSM/ISSE positions.

*Map this to your organization.* This role's reporting chain is the most
Component-variable in the library: the ISSM may sit in the program office or
under the CIO/AO chain, and the Authorizing Official, Security Control
Assessor, and cATO approval authorities are all outside the program. eMASS (or
the Component equivalent) is the system of record for the RMF artifacts —
these templates are presentation/coordination copies of that record, never a
substitute for it. Where the SAR is concerned, the SCA's independent judgment
is theirs; you assemble and coordinate, you do not soften findings.

## Documents you own

You own the RMF suite and the cyber T&E working products.

<!-- BEGIN GENERATED: own -->
| Template | Contributors | When | Pathways |
|---|---|---|---|
| `templates/briefings/desk-cards/cy` | PA | reference card (generated from raci.csv) | all |
| `templates/engineering/cyber/acd` | TE | adversarial DT&E per TEMP | all |
| `templates/engineering/cyber/cato-sbom` | SW CDM | continuous (per release) | SWP |
| `templates/engineering/cyber/conmon` | SW | post-ATO continuous | all |
| `templates/engineering/cyber/ctt-report` | TE CE | early DT&E (mission-based cyber risk) | all |
| `templates/engineering/cyber/cvi` | TE | cooperative vulnerability DT&E | all |
| `templates/engineering/cyber/poam` | SW CE | continuous after assessment | all |
| `templates/engineering/cyber/sap` | TE | pre-assessment | all |
| `templates/engineering/cyber/sar` | TE | assessment complete | all |
| `templates/engineering/cyber/ssp` | CE SW HW | Milestone B / pre-ATO | all |
| `templates/engineering/cyber/temp-cyber-annex` | TE | with TEMP | MCA MTA SWP |
<!-- END GENERATED: own -->

Ownership notes. The **SSP** (`templates/engineering/cyber/ssp`) is yours,
but its hardest sections come from others — the [Chief Engineer](ce.md)
contributes the architecture and boundary, SW/HW the implementation detail —
and the checklist's first item is that the document matches eMASS as of a
stated sync date: "owning" the SSP means owning that reconciliation. The
**SAR** (`templates/engineering/cyber/sar`) records the SCA's independent
recommendation; you own production and eMASS reconciliation, not the
conclusions. The **POA&M** (`templates/engineering/cyber/poam`) is the one
document here that never finishes — it is continuous after first assessment,
CSV-driven, and the first thing an AO's staff checks for staleness.

## Documents you contribute to

You write the security sections of engineering and strategy documents owned
by others.

<!-- BEGIN GENERATED: contrib -->
| Template | Owner | When |
|---|---|---|
| `templates/core/isp` | CE | Milestone B |
| `templates/core/ppp` | PPL | every milestone and major review |
| `templates/core/temp` | TE | Milestone B; updated each phase |
| `templates/engineering/design/sad` | SW | pre-PDR |
| `templates/engineering/design/sdd` | SW | CDR |
| `templates/engineering/design/srs` | SW | SRR through PDR |
| `templates/engineering/software/sdp` | SW | pre-SRR / contract start |
| `templates/engineering/software/stp` | SW | pre-software qualification |
| `templates/engineering/verification/test-plan` | TE | pre-TRR |
| `templates/swp/acq-strategy` | PM | SWP planning phase |
<!-- END GENERATED: contrib -->

### Sections you typically write

- **PPP** (`templates/core/ppp`): Appendix C, the Cybersecurity Strategy —
  the statutory appendix the milestone package cannot ship without — plus
  cyber inputs to the CPI protection and SCRM sections (the PPL owns the
  document).
- **TEMP** (`templates/core/temp`): the cyber portions of the evaluation
  framework, delivered as the cyber annex you own
  (`templates/engineering/cyber/temp-cyber-annex`).
- **ISP** (`templates/core/isp`): cybersecurity and authorization-status
  content for interoperability certification.
- **SRS/SDD/SAD** (`templates/engineering/design/`): security requirements
  (derived from the control baseline) and security-relevant architecture
  views.
- **SDP and STP** (`templates/engineering/software/`): secure development
  practices and security test integration.
- **Test plan** (`templates/engineering/verification/test-plan`): cyber test
  objectives and constraints for events that combine functional and cyber
  scope.
- **SWP acquisition strategy** (`templates/swp/acq-strategy`): the cATO
  approach and continuous-authorization evidence plan.

## Documents you review or sign

<!-- BEGIN GENERATED: review -->
| Template | Owner | When |
|---|---|---|
<!-- END GENERATED: review -->

The RACI assigns this role no repo-tracked reviewer rows: within the template
library, cyber review flows through the CE and PM. Your formal review and
signature authority lives in the RMF chain instead — ISSM certifications in
eMASS, SCA and AO signatures on the assessment and authorization decisions —
and is Component-dependent. Apply the same standard when reviewing informally:
every claim in a program document about authorization status, control
posture, or residual risk must match eMASS on the day it is signed.

## Lifecycle timeline

Ordered for MCA; MTA/SWP compressions at the end.

1. **Pre-Milestone A:** register the system and categorize (CNSSI 1253);
   draft PPP Appendix C for the first PPP issue — the PPP is due at *every*
   milestone, so the appendix starts now and is updated forever.
2. **Milestone A–SRR:** push security requirements into the SRS and SSS while
   requirements are cheap to change; contribute to the SDP.
3. **Early EMD:** run the Cyber Table Top (`templates/engineering/cyber/ctt-report`)
   — early DT&E, mission-based cyber risk — and feed its results into the
   test priorities and the RIO register.
4. **Pre-Milestone B:** SSP (`templates/engineering/cyber/ssp`) mature for
   pre-ATO; TEMP cyber annex coordinated with the [T&E Lead](te.md) and
   through the Cyber Working Group; SAP (`templates/engineering/cyber/sap`)
   before assessment.
5. **Milestone B:** SSP delivered; PPP Appendix C updated; annex in the
   approved TEMP.
6. **Assessment:** SCA executes per the SAP; SAR
   (`templates/engineering/cyber/sar`) at assessment complete; POA&M opens
   for every unremediated finding and never closes.
7. **CVI then ACD** (`templates/engineering/cyber/cvi`, `acd`): cooperative
   vulnerability DT&E, then adversarial DT&E per the TEMP annex progression
   (CTT → CVI → ACD); results feed the SAR, POA&M, and the OT readiness call.
8. **ATO:** ConMon strategy (`templates/engineering/cyber/conmon`) active
   post-ATO; POA&M cadence per AO direction.
9. **Milestone C and beyond:** reauthorization/ConMon cycles; PPP Appendix C
   at every milestone; ACD before IOT&E as the TEMP directs.

**MTA:** same RMF and cyber T&E set (pathways: all), compressed — start
categorization and the CTT at pathway initiation or the ATO becomes the
fielding critical path. **SWP:** the cATO/SBOM package
(`templates/engineering/cyber/cato-sbom`) replaces the episodic ATO cycle —
it is per-release and continuous; ConMon and the POA&M become the operating
rhythm rather than milestone artifacts.

## Workflows

### POA&M (`templates/engineering/cyber/poam`)

1. Copy `templates/engineering/cyber/poam`; fill the metadata block; this
   template is CSV-driven.
2. Export the current POA&M from eMASS; reconcile into `poam.csv` in the
   template directory — the CSV is the working artifact; eMASS remains the
   system of record and the checklist requires reconciliation as of a stated
   date.
3. Verify every open finding and scan-derived weakness has an item, each with
   resources, a scheduled milestone date, and status; delayed milestones get
   revised dates and AO notification where required.
4. `make one T=templates/engineering/cyber/poam` (add `final` for release);
   verify CUI markings.
5. Route per AO battle rhythm; record completed-item validation evidence in
   eMASS, not just the CSV.

### SSP (`templates/engineering/cyber/ssp`)

1. Copy `templates/engineering/cyber/ssp`; fill metadata; use the `cui` class
   option and CUI fields.
2. Pull the boundary diagram and architecture from the [Chief Engineer](ce.md);
   it must match the registered eMASS boundary, with current agreements for
   every interconnection.
3. Document categorization (CNSSI 1253) with overlay justification; status
   every control family; trace Planned/Partially Implemented items to POA&M
   entries.
4. Sync named officials against current eMASS role assignments; record the
   sync date.
5. `make one T=templates/engineering/cyber/ssp` with `final`; route to ISSM
   certification and the SCA/AO per your Component's RMF workflow (PM is the
   repo-tracked reviewer).

### TEMP cyber annex (`templates/engineering/cyber/temp-cyber-annex`)

1. Copy the directory; align metadata (version, date) with the parent TEMP.
2. Map every attack-surface element to a test event or a documented
   exclusion; lay in the CTT → CVI → ACD progression against the TEMP
   integrated schedule and decision points.
3. Cite current validated threat products by version and date; get cyber
   measures into the TEMP evaluation framework and range/team/funding needs
   into the TEMP resource tables (coordinate both with the [T&E Lead](te.md)).
4. Obtain Cyber Working Group concurrence; `make one
   T=templates/engineering/cyber/temp-cyber-annex` with `final`; the annex
   rides the TEMP signature chain.

## Quality bar

Most-rejected findings on CY-owned documents:

- Document does not match eMASS (counts, findings, officials, boundary) as of
  a stated sync date — the universal killer across SSP, SAR, and POA&M.
- Boundary diagram disagrees with the registered boundary, or
  interconnections lack current agreements.
- Planned/Partially Implemented controls with no traced POA&M entry.
- POA&M items missing resources, milestone dates, or status; milestone dates
  in the past with no revision or AO notification.
- SAR risk levels asserted without likelihood/impact rationale per
  NIST SP 800-30.
- SAR findings unreconciled with eMASS test results, or deviations from the
  approved SAP undocumented.
- Attack-surface elements in the annex mapped to neither an event nor a
  documented exclusion.
- Threat references without version and date, or stale validated products.
- Cyber events absent from the TEMP schedule and resource tables.
- CUI markings and distribution statements unverified — this suite is
  routinely CUI end to end.

## Handoffs

**Inputs you need:**

- [Chief Engineer](ce.md): system architecture and boundary for the SSP;
  security requirements flowdown into specs.
- [T&E Lead](te.md): TEMP schedule and resources for the annex; integrated
  event windows for CVI/ACD; test results affecting control status.
- SW lead: SBOMs and release data for cATO evidence and ConMon; secure
  development evidence.
- PPL: the PPP structure and CPI list your Appendix C must align with.
- [Program Manager](pm.md): risk-acceptance posture and fielding dates that
  drive the authorization schedule.

**Consumers of your outputs:** the AO/SCA chain (authorization package), the
[PM](pm.md) (authorization status at decision reviews), the [TE](te.md) lead
(annex drives cyber test scope), the PPL (Appendix C), and the
[KO](ko.md) (RMF-driven requirements written into the SOW/PWS).

**Meetings that carry the handoffs:** the Cyber Working Group (annex, event
scheduling, CTT/CVI/ACD planning), the RMF/authorization sync with the AO
staff (POA&M and ConMon cadence), the T&E WIPT (schedule integration), and
the program protection working group (PPP Appendix C).
