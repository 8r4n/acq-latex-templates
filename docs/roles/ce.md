# Chief Engineer / Lead Systems Engineer — template guide

**Role snapshot.** The CE/LSE is the technical authority inside the program
office: owner of the technical baseline (specifications, interfaces, VCRM),
the engineering planning documents (SEP, DE/M&S plan), and the technical
review chain from SRR through PRR. Under the AAF you are the PM's technical
counterpart at every milestone and the chair or technical gatekeeper for
event-driven reviews per DoWI 5000.88. DAWIA alignment: Engineering and
Technical Management functional area.

*Map this to your organization.* Titles vary (Chief Engineer, Lead Systems
Engineer, Technical Director); so does the seat of technical authority — in
some Components independent technical authority sits outside the program
office (e.g., a systems command technical warrant chain), which changes who
signs the SEP and who chairs PDR/CDR. Independent review chairs are required
for some ACAT levels; check your Component's engineering policy. The ISP owner
also varies (CE here; sometimes a CIO/interoperability office).

## Documents you own

You own the technical planning, specification, interface, and review-package
templates — the documents that define and audit the technical baseline.

<!-- BEGIN GENERATED: own -->
| Template | Contributors | When | Pathways |
|---|---|---|---|
| `templates/briefings/desk-cards/ce` | PA | reference card (generated from raci.csv) | all |
| `templates/core/de-ms-plan` | SW TE CDM | Milestone A | MCA MTA SWP |
| `templates/core/isp` | SW CY TE | Milestone B | MCA DBS |
| `templates/core/sep` | TE SE SW HW CDM | every milestone | MCA MTA |
| `templates/core/ssra` | TE | Milestone B | MCA |
| `templates/core/tra-report` | HW SW | Milestone B (statutory for MDAPs) | MCA |
| `templates/engineering/design/trade-study` | HW SW BFM | as needed (design decisions) | all |
| `templates/engineering/interfaces/icd` | HW SW | PDR/CDR | all |
| `templates/engineering/interfaces/irs` | SW HW | SRR through PDR | all |
| `templates/engineering/reviews/cdr` | HW SW TE SE CDM | Critical Design Review | MCA MTA |
| `templates/engineering/reviews/pdr` | HW SW TE SE CDM | Preliminary Design Review | MCA MTA |
| `templates/engineering/reviews/prr` | HW PSM | Production Readiness Review | MCA MTA |
| `templates/engineering/reviews/sfr` | HW SW TE SE CDM | System Functional Review | MCA MTA |
| `templates/engineering/reviews/srr` | HW SW TE SE CDM | System Requirements Review | MCA MTA SWP |
| `templates/engineering/reviews/svr` | TE CDM | System Verification Review / FCA | MCA MTA |
| `templates/engineering/safety-reliability/tpm-report` | HW SW SE | recurring (program battle rhythm) | all |
| `templates/engineering/specs/item-spec` | HW SW | PDR/CDR (allocated/product baseline) | all |
| `templates/engineering/specs/sss` | TE HW SW | SFR (functional baseline) | all |
| `templates/engineering/verification/vcrm` | TE | SFR onward (living document) | all |
<!-- END GENERATED: own -->

Ownership notes. The **SEP** (`templates/core/sep`) is due at *every*
milestone and is the integrating document for the whole engineering track —
TE, SE, SW, HW, and CDM all contribute, and its checklist holds you to
consistency with the AS, TEMP, LCSP, and IMS; owning it means keeping those
five documents from contradicting each other. The **TRA report**
(`templates/core/tra-report`) is yours to produce but *not* yours to
conclude: the assessment team must be independent, and the checklist requires
the program office's role to be limited to evidence provision, with
team/program disagreements recorded rather than suppressed. The **system
spec** (`templates/engineering/specs/sss`) and the **VCRM**
(`templates/engineering/verification/vcrm`) are a single system: every `\req`
in the spec must appear exactly once in the VCRM, and the VCRM version must
match the spec baseline it verifies.

## Documents you contribute to

You contribute the technical content of nearly every strategy and contracting
document; the table lists the assignments of record.

<!-- BEGIN GENERATED: contrib -->
| Template | Owner | When |
|---|---|---|
| `templates/briefings/minutes` | PA | as needed |
| `templates/briefings/review-deck` | PM | milestone and decision reviews |
| `templates/contracting/ja` | KO | pre-award (other than full and open) |
| `templates/contracting/market-research` | KO | pre-solicitation |
| `templates/contracting/pws` | KO | solicitation development |
| `templates/contracting/rfi` | KO | market research |
| `templates/contracting/rfp-lm` | KO | solicitation development |
| `templates/contracting/soo` | KO | solicitation development |
| `templates/contracting/sow` | KO | solicitation development |
| `templates/contracting/ssp` | KO | pre-RFP release |
| `templates/core/apb` | PM | Milestone B (updates on breach) |
| `templates/core/as` | PM | Milestone A; updated each milestone |
| `templates/core/conops` | PM | pre-Milestone A (sponsor-owned; PMO-drafted) |
| `templates/core/data-mgmt-strategy` | CDM | Milestone A with IP Strategy |
| `templates/core/hsi-plan` | SE | Milestone B |
| `templates/core/ip-strategy` | PM | Milestone A; updated each milestone |
| `templates/core/lcsp` | PSM | Milestone B; updated each milestone |
| `templates/core/lmdp` | PM | Milestone B (Component intel-dependent) |
| `templates/core/peshe` | SE | Milestone B |
| `templates/core/ppp` | PPL | every milestone and major review |
| `templates/core/rio` | PM | Milestone A; then continuous |
| `templates/core/temp` | TE | Milestone B; updated each phase |
| `templates/cost/aoa-report` | BFM | pre-Milestone A |
| `templates/cost/aoa-study-plan` | BFM | Materiel Development Decision |
| `templates/cost/card` | BFM | each milestone estimate cycle |
| `templates/cost/igce` | BFM | per contract action |
| `templates/cost/imp` | PA | contract award |
| `templates/cost/ims` | PA | contract award; updated at each milestone and monthly for status |
| `templates/cost/wbs` | PA | Milestone A / contract award |
| `templates/dbs/cip` | PM | BCAC phase gates |
| `templates/dbs/cns` | PM | BCAC start |
| `templates/engineering/cyber/ctt-report` | CY | early DT&E (mission-based cyber risk) |
| `templates/engineering/cyber/poam` | CY | continuous after assessment |
| `templates/engineering/cyber/ssp` | CY | Milestone B / pre-ATO |
| `templates/engineering/design/analysis-report` | HW | PDR/CDR evidence |
| `templates/engineering/design/hdd` | HW | PDR/CDR |
| `templates/engineering/design/mass-properties` | HW | CDR onward (vehicles) |
| `templates/engineering/design/sad` | SW | pre-PDR |
| `templates/engineering/design/srs` | SW | SRR through PDR |
| `templates/engineering/reviews/pca` | CDM | Physical Configuration Audit |
| `templates/engineering/reviews/trr` | TE | Test Readiness Review |
| `templates/engineering/safety-reliability/cmp` | CDM | Milestone A/B |
| `templates/engineering/software/sdp` | SW | pre-SRR / contract start |
| `templates/engineering/tdp/binder` | CDM | TDP delivery events |
| `templates/engineering/tdp/option-worksheet` | CDM | RFP development |
| `templates/engineering/tdp/scd` | HW | CDR onward |
| `templates/engineering/verification/test-plan` | TE | pre-TRR |
| `templates/mta/acq-strategy` | PM | MTA initiation |
| `templates/mta/rapid-fielding-plan` | PM | MTA initiation (fielding path) |
| `templates/mta/rapid-prototyping-plan` | PM | MTA initiation (prototyping path) |
| `templates/mta/transition-plan` | PM | before 5-year MTA limit |
| `templates/swp/cns` | PM | SWP start |
| `templates/uca/coa-analysis` | PM | urgent need validated |
<!-- END GENERATED: contrib -->

### Sections you typically write

- **Acquisition Strategy** (`templates/core/as`): the technical approach,
  technical risk, and design-maturity narrative.
- **TEMP** (`templates/core/temp`): system description, technical parameters
  under evaluation, and the developmental evaluation framework linkage to
  TPMs and the VCRM.
- **SOW/PWS/SOO** (`templates/contracting/`): the engineering task statements
  — technical reviews, specification compliance, TDP delivery — written so
  every data-generating task cites a CDRL (the KO owns format).
- **PPP** (`templates/core/ppp`): CPI identification and the
  engineering-level protection measures.
- **CARD and WBS** (`templates/cost/card`, `templates/cost/wbs`): technical
  description and the product-oriented WBS structure per MIL-STD-881F.
- **RMF SSP** (`templates/engineering/cyber/ssp`): system architecture and
  boundary description supporting the [Cybersecurity Lead](cy.md).
- **Design documents** (HDD, SAD, SRS): requirements allocation and
  design-constraint sections supporting the HW/SW leads.

## Documents you review or sign

You are the technical reviewer of record for design, test, cyber, and
sustainment-engineering products.

<!-- BEGIN GENERATED: review -->
| Template | Owner | When |
|---|---|---|
| `templates/briefings/review-deck` | PM | milestone and decision reviews |
| `templates/core/adm` | PM | each decision point (drafted for MDA) |
| `templates/core/apb` | PM | Milestone B (updates on breach) |
| `templates/core/as` | PM | Milestone A; updated each milestone |
| `templates/core/conops` | PM | pre-Milestone A (sponsor-owned; PMO-drafted) |
| `templates/core/hsi-plan` | SE | Milestone B |
| `templates/core/lcsp` | PSM | Milestone B; updated each milestone |
| `templates/core/lmdp` | PM | Milestone B (Component intel-dependent) |
| `templates/core/peshe` | SE | Milestone B |
| `templates/core/ppp` | PPL | every milestone and major review |
| `templates/core/rio` | PM | Milestone A; then continuous |
| `templates/core/temp` | TE | Milestone B; updated each phase |
| `templates/cost/card` | BFM | each milestone estimate cycle |
| `templates/cost/imp` | PA | contract award |
| `templates/cost/ims` | PA | contract award; updated at each milestone and monthly for status |
| `templates/cost/wbs` | PA | Milestone A / contract award |
| `templates/dbs/cip` | PM | BCAC phase gates |
| `templates/dbs/cns` | PM | BCAC start |
| `templates/engineering/cyber/acd` | CY | adversarial DT&E per TEMP |
| `templates/engineering/cyber/cato-sbom` | CY | continuous (per release) |
| `templates/engineering/cyber/conmon` | CY | post-ATO continuous |
| `templates/engineering/cyber/cvi` | CY | cooperative vulnerability DT&E |
| `templates/engineering/cyber/sap` | CY | pre-assessment |
| `templates/engineering/cyber/sar` | CY | assessment complete |
| `templates/engineering/cyber/temp-cyber-annex` | CY | with TEMP |
| `templates/engineering/design/analysis-report` | HW | PDR/CDR evidence |
| `templates/engineering/design/hdd` | HW | PDR/CDR |
| `templates/engineering/design/mass-properties` | HW | CDR onward (vehicles) |
| `templates/engineering/design/sad` | SW | pre-PDR |
| `templates/engineering/design/sdd` | SW | CDR |
| `templates/engineering/design/srs` | SW | SRR through PDR |
| `templates/engineering/reviews/trr` | TE | Test Readiness Review |
| `templates/engineering/safety-reliability/fmeca` | SE | PDR/CDR |
| `templates/engineering/safety-reliability/mra` | HW | pre-Milestone C |
| `templates/engineering/safety-reliability/rm-report` | SE | PDR/CDR; updated with test data |
| `templates/engineering/safety-reliability/shra` | SE | continuous per MIL-STD-882E |
| `templates/engineering/software/sdp` | SW | pre-SRR / contract start |
| `templates/engineering/software/stp` | SW | pre-software qualification |
| `templates/engineering/software/str` | SW | post-test |
| `templates/engineering/software/svd` | SW | each software release |
| `templates/engineering/sustainment/cpcp` | SE | Milestone B |
| `templates/engineering/sustainment/dmsms` | PSM | Milestone B onward |
| `templates/engineering/sustainment/lora` | PSM | EMD phase |
| `templates/engineering/tdp/associated-lists` | HW | CDR through PCA |
| `templates/engineering/tdp/binder` | CDM | TDP delivery events |
| `templates/engineering/tdp/iuid-plan` | CDM | Milestone C / production |
| `templates/engineering/tdp/mgmt-validation` | CDM | TDP delivery and validation |
| `templates/engineering/tdp/packaging` | PSM | production/fielding |
| `templates/engineering/tdp/qap` | HW | CDR onward |
| `templates/engineering/tdp/scd` | HW | CDR onward |
| `templates/engineering/tdp/tdp-index` | CDM | CDR through PCA |
| `templates/engineering/verification/test-plan` | TE | pre-TRR |
| `templates/engineering/verification/test-procedure` | TE | pre-TRR |
| `templates/engineering/verification/test-report` | TE | post-test |
| `templates/mta/acq-strategy` | PM | MTA initiation |
| `templates/mta/rapid-fielding-plan` | PM | MTA initiation (fielding path) |
| `templates/mta/rapid-prototyping-plan` | PM | MTA initiation (prototyping path) |
| `templates/mta/transition-plan` | PM | before 5-year MTA limit |
| `templates/swp/acq-strategy` | PM | SWP planning phase |
| `templates/swp/cns` | PM | SWP start |
| `templates/swp/user-agreement` | PM | SWP planning phase |
| `templates/uca/assessment-disposition` | PM | post-fielding assessment |
| `templates/uca/coa-analysis` | PM | urgent need validated |
<!-- END GENERATED: review -->

Review standard: you review for baseline integrity and traceability — does
this artifact trace to a requirement in the current baseline, does it use the
same TPM values and review dates as the SEP, and does it create or retire the
technical risk it claims. For review packages you also enforce the entry/exit
criteria discipline: criteria are event-driven and evidence-backed, never
calendar-driven. Your signature on the TEMP and APB pages certifies that test
scope and baseline parameters match the technical baseline you own.

## Lifecycle timeline

Ordered for MCA; MTA/SWP compressions at the end.

1. **Pre-Milestone A:** contribute alternatives analysis to the AoA; start
   the SEP and the DE/M&S plan (`templates/core/de-ms-plan`) — both due at A.
   Begin drafting the SSS skeleton now; you cannot run SRR without it.
2. **Milestone A:** SEP v1 approved; DE/M&S plan approved; ISP tasking starts.
3. **SRR** (`templates/engineering/reviews/srr`): system requirements
   baselined. Start the VCRM the same week the SSS baselines — the VCRM is a
   living document from SFR onward and is unrecoverable if started at TRR.
4. **SFR** (`templates/engineering/reviews/sfr`): functional baseline; SSS
   signed. IRS (`templates/engineering/interfaces/irs`) matures alongside.
5. **Pre-Milestone B:** TRA (statutory for MDAPs — start evidence collection
   six months out; independent team formation is the long pole), SSRA, ISP,
   SEP update, CARD technical inputs for the estimate cycle.
6. **PDR** (`templates/engineering/reviews/pdr`): allocated baseline;
   item performance specs (`templates/engineering/specs/item-spec`), ICD/IRS
   maturity, FMECA and R&M inputs from SE.
7. **Milestone B:** SEP, TRA, ISP, SSRA delivered; sign TEMP coordination.
8. **CDR** (`templates/engineering/reviews/cdr`): initial product baseline;
   item detail specs, ICDs complete, TDP elements begin (HW/CDM own most).
9. **TRR support:** the [T&E Lead](te.md) owns TRR; you verify
   procedure-to-requirement traceability against your VCRM.
10. **SVR/FCA** (`templates/engineering/reviews/svr`): you own the package;
    the VCRM must show every requirement verified, waived (with authority
    cited), or dispositioned.
11. **PRR, then PCA** (CDM-owned): product baseline audit; your role shifts
    to configuration-change discipline.

**MTA:** same review chain compressed — SRR/SFR/PDR/CDR still apply
(`pathways` column: MCA MTA), but the SEP and reviews are scoped to the
prototype/fielding objective; the TRA is not statutory. **SWP:** no SFR/CDR
cadence; your load shifts to the SAD/SRS review chain, the DE/M&S plan, and
architecture oversight of continuous delivery — SRR remains the anchor
review.

## Workflows

### System/Subsystem Specification (`templates/engineering/specs/sss`)

1. Copy the directory; the spec uses `dodacqspec.cls` — set `\ReqPrefix{SSS}`
   and fill the metadata block.
2. Write every requirement with `\req[key]{The system shall ...}` — auto-IDs
   increment by 10 (SSS-0010, SSS-0020). Never hand-number; never reuse a key.
3. Emit the six MIL-STD-961E sections with `\specsections`; Section 4 methods
   use `\vmI \vmA \vmD \vmT`.
4. Every `\req` must get a Section 4 verification row; `\reqref{key}` carries
   the same IDs into the VCRM so the matrix and spec cannot drift.
5. `make one T=templates/engineering/specs/sss`; compile with `final` for the
   baseline copy; route signatures PM/CDM per the RACI reviewer row.

### VCRM (`templates/engineering/verification/vcrm`)

1. Copy `templates/engineering/verification/vcrm`; cite the governing spec
   version in the metadata and references.
2. One row per `\req` ID (use `\reqref`), method verbatim from spec Section 4,
   verification event defined in the matrix's Section 3.
3. Update status after every test report from the [T&E Lead](te.md); waived
   or failed rows must cite the approving authority.
4. Rebaseline the matrix version whenever the spec rebaselines.
5. `make one T=templates/engineering/verification/vcrm` before each review;
   the SVR package consumes it directly.

### Review packages (SRR–SVR, e.g. `templates/engineering/reviews/pdr`)

1. Copy the review directory ~6 weeks out; fill metadata; status the entry
   criteria table with links to evidence artifacts (specs, analyses, VCRM).
2. Assemble from *existing* artifacts — the package indexes evidence, it does
   not restate it.
3. Distribute the compiled package the template's stated working-days ahead
   of the review; compile with `final`.
4. After the review, disposition exit criteria and action items in the same
   document; route the authorization signature (PM reviewer per RACI).

## Quality bar

Most-rejected findings on CE-owned documents:

- Entry/exit criteria that are calendar dates, not demonstrated-maturity
  events (SEP checklist's headline item).
- TPMs without time-phased planned profiles or intervention thresholds.
- SEP inconsistent with the AS, TEMP, LCSP, or IMS.
- A "shall" in the spec that never appears in the VCRM — or appears twice.
- VCRM methods that paraphrase rather than match spec Section 4 verbatim.
- VCRM rows citing verification events defined nowhere.
- TRL claims without a dated evidence artifact and demonstration environment;
  "relevant environment" undefined or applied inconsistently.
- TRA maturation plans not funded or not in the IMS.
- Review packages missing evidence links for statused entry criteria.
- Digital engineering section that never names the authoritative source of
  truth.

## Handoffs

**Inputs you need:**

- [T&E Lead](te.md): test reports for VCRM status; TEMP verification approach
  matching your spec Section 4 methods.
- HW/SW leads (Tier-2 guides pending): design artifacts (HDD, SAD, SRS, SDD)
  as review-package evidence; TRL evidence for the TRA.
- SE lead: FMECA, R&M, safety analyses feeding PDR/CDR and spec derating
  requirements.
- CDM: configuration baselines and change status; TDP index for SVR/PCA.
- [Program Manager](pm.md): approved AS/APB constraints your SEP must match.

**Consumers of your outputs:** the [PM](pm.md) (review results and TRA feed
milestone decisions), [TE](te.md) (spec Section 4 and VCRM drive the TEMP and
test plans), [KO](ko.md) (specs and TDP requirements attach to the RFP),
[CY](cy.md) (architecture/boundary description for the SSP),
[PSM](psm.md) (design data for LORA and DMSMS).

**Meetings that carry the handoffs:** the technical review board / ERB you
chair (baseline changes), the technical reviews themselves (SRR–SVR), the
TEMP working-level integrated product team with TE and CY, and the PM's
battle-rhythm review where TPM status (`templates/engineering/safety-reliability/tpm-report`)
is briefed.
