# Configuration & Data Manager — template guide

**Role snapshot.** The Configuration & Data Manager (CDM) owns the program's
baselines and its data: the CM Plan, the Data Management Strategy, the TDP
index/binder/delivery machinery, IUID planning, and the Physical Configuration
Audit. Just as the [PPL](ppl.md) advises every role on markings, the CDM
enforces record-of-changes and version discipline on *every* document in this
library. The TDP and PCA work peaks on MCA/MTA hardware programs; CM and data
management apply on every pathway. DAWIA alignment: Engineering and Technical
Management for configuration management, with data-management duties that some
Components align to Life Cycle Logistics or Program Management. *Map this to
your organization:* CM and DM are sometimes two people; the PDM/PLM system
administrator may be a third. Component-dependent flags: the data-rights
matrix is [KO](ko.md)-owned per `raci.csv` (you contribute); some offices run
it out of the CM shop — either way the assertions belong to counsel and the KO.

## Documents you own

You own the CM/DM plans, the TDP assembly-and-delivery set, and the PCA.

<!-- BEGIN GENERATED: own -->
| Template | Contributors | When | Pathways |
|---|---|---|---|
| `templates/core/data-mgmt-strategy` | CE KO PPL | Milestone A with IP Strategy | all |
| `templates/engineering/reviews/pca` | CE HW | Physical Configuration Audit | MCA MTA |
| `templates/engineering/safety-reliability/cmp` | CE | Milestone A/B | all |
| `templates/engineering/tdp/binder` | HW CE | TDP delivery events | MCA MTA |
| `templates/engineering/tdp/iuid-plan` | PSM HW | Milestone C / production | MCA MTA |
| `templates/engineering/tdp/mgmt-validation` | HW KO | TDP delivery and validation | MCA MTA |
| `templates/engineering/tdp/option-worksheet` | KO CE | RFP development | MCA MTA |
| `templates/engineering/tdp/tdp-index` | HW SW | CDR through PCA | MCA MTA |
<!-- END GENERATED: own -->

The CMP (`templates/engineering/safety-reliability/cmp`) is your charter: it
names the baselines, the change authorities, and the CCB machinery everything
else assumes. The Data Management Strategy pairs with the [PM](pm.md)'s IP
Strategy at Milestone A and drives what the [KO](ko.md) puts on the CDRL. The
TDP set (index, binder, management/validation, option worksheet, IUID plan) is
the delivery machinery for the [HW lead](hw.md)'s data — you own the
completeness and integrity of the package, not the engineering content. The
PCA is where all of it is audited against the as-built article.

## Documents you contribute to

<!-- BEGIN GENERATED: contrib -->
| Template | Owner | When |
|---|---|---|
| `templates/contracting/sow` | KO | solicitation development |
| `templates/core/de-ms-plan` | CE | Milestone A |
| `templates/core/ip-strategy` | PM | Milestone A; updated each milestone |
| `templates/core/sep` | CE | every milestone |
| `templates/engineering/cyber/cato-sbom` | CY | continuous (per release) |
| `templates/engineering/design/hdd` | HW | PDR/CDR |
| `templates/engineering/reviews/cdr` | CE | Critical Design Review |
| `templates/engineering/reviews/pdr` | CE | Preliminary Design Review |
| `templates/engineering/reviews/sfr` | CE | System Functional Review |
| `templates/engineering/reviews/srr` | CE | System Requirements Review |
| `templates/engineering/reviews/svr` | CE | System Verification Review / FCA |
| `templates/engineering/software/sdp` | SW | pre-SRR / contract start |
| `templates/engineering/software/svd` | SW | each software release |
| `templates/engineering/sustainment/dmsms` | PSM | Milestone B onward |
| `templates/engineering/tdp/associated-lists` | HW | CDR through PCA |
| `templates/engineering/tdp/rights-matrix` | KO | proposal evaluation / TDP delivery |
| `templates/engineering/tdp/scd` | HW | CDR onward |
<!-- END GENERATED: contrib -->

### Which sections you write

- **SOW** (`templates/contracting/sow`): the CM and data-management task
  language and the CDRL structure behind it, for the [KO](ko.md).
- **IP Strategy / DE-M&S plan** (`templates/core/ip-strategy`,
  `de-ms-plan`): data-deliverable and rights content; model/data
  configuration-control approach.
- **SEP** (`templates/core/sep`): the configuration and data management
  section of the [CE](ce.md)'s plan.
- **cATO/SBOM package** (`templates/engineering/cyber/cato-sbom`): evidence
  indexing and configuration control of the [CY lead](cy.md)'s package.
- **HDD / SCD / associated lists** (`templates/engineering/design/hdd`,
  `templates/engineering/tdp/scd`, `associated-lists`): numbering, revision,
  and format rules in [HW](hw.md)-owned documents.
- **Review packages** (`templates/engineering/reviews/srr|sfr|pdr|cdr|svr`):
  baseline status and configuration-audit readiness; for SVR/FCA you
  assemble the audit evidence with the [CE](ce.md) and [TE](te.md).
- **SDP** (`templates/engineering/software/sdp`): the software CM section —
  boards, thresholds, repositories — with the [SW lead](sw.md).
- **DMSMS plan** (`templates/engineering/sustainment/dmsms`): item-data and
  parts-list configuration content for the [PSM](psm.md).
- **Rights matrix** (`templates/engineering/tdp/rights-matrix`): the
  markings-verification data behind the [KO](ko.md)'s assertions attachment.

## Documents you review or sign

<!-- BEGIN GENERATED: review -->
| Template | Owner | When |
|---|---|---|
| `templates/engineering/interfaces/icd` | CE | PDR/CDR |
| `templates/engineering/interfaces/irs` | CE | SRR through PDR |
| `templates/engineering/software/svd` | SW | each software release |
| `templates/engineering/specs/item-spec` | CE | PDR/CDR (allocated/product baseline) |
| `templates/engineering/specs/sss` | CE | SFR (functional baseline) |
<!-- END GENERATED: review -->

Your review standard on the specs, interface documents, and SVD: identifier
and revision correctness. Does the document control block match the CM system
of record; do part/document numbers follow the CMP rules; do version
identifiers match baseline tags; is the change history complete and does the
title page version agree with the last `\ChangeRecord` row? You are the
reviewer who catches the document that is right about everything except which
revision it describes.

## Lifecycle timeline (MCA, with MTA/SWP notes)

1. **Milestone A:** CMP first cut
   (`templates/engineering/safety-reliability/cmp`) and the Data Management
   Strategy (`templates/core/data-mgmt-strategy`) alongside the IP Strategy.
   Sequencing advice: the DMS must exist before the [KO](ko.md) builds the
   CDRL — data rights and formats are cheap at RFP time and ruinous later.
2. **RFP development:** TDP option worksheet
   (`templates/engineering/tdp/option-worksheet`) tailors DI-SESS-80776 into
   the solicitation; SOW CM/DM tasks and rights-matrix support to the KO.
3. **SFR → PDR:** functional then allocated baselines established per the
   CMP; CCB cadence running; review-package baseline sections.
4. **CDR → TDP deliveries:** TDP index
   (`templates/engineering/tdp/tdp-index`) live from CDR; binder
   (`templates/engineering/tdp/binder`) assembled per delivery event;
   management/validation plan and report
   (`templates/engineering/tdp/mgmt-validation`) around each delivery.
5. **Milestone C / production:** IUID plan
   (`templates/engineering/tdp/iuid-plan`) with the [PSM](psm.md) and
   [HW lead](hw.md) before items are marked.
6. **SVR/FCA then PCA:** support the FCA evidence, then own the PCA package
   (`templates/engineering/reviews/pca`) — as-built audited against the TDP;
   product baseline established at close-out.
7. **MTA:** same baseline/TDP arc compressed; the transition decision needs
   a validated TDP earlier. **SWP:** the CM center of gravity shifts to
   baseline tags, SVD review, and cATO evidence indexing with the
   [SW](sw.md)/[CY](cy.md) leads each release.

## Workflows

### CMP (`templates/engineering/safety-reliability/cmp`)

1. Copy; fill metadata. Address all five EIA-649 CM functions.
2. Build the baseline table — establishing event and change authority per
   baseline; make Class I/II classification criteria unambiguous and
   consistent with EIA-649-1.
3. Charter the CCB (membership, authority limits); name the CSA system of
   record and the as-built tracking approach; align FCA/PCA entry criteria
   with the IMS.
4. `make one T=templates/engineering/safety-reliability/cmp`; compile with
   `final`; PM reviews.

### TDP index with `tdp-index.csv` (`templates/engineering/tdp/tdp-index`)

1. Copy the directory. The index table renders from **`tdp-index.csv`** via
   `\csvreader` — regenerate that CSV from the PDM/PLM system; never
   hand-edit it.
2. Verify two-way completeness: every delivered file has an index row and
   every row a file; revision letters match title blocks/model metadata;
   CAGE codes match the design activity of record.
3. Check the TDP type and baseline statement against the contract SOW and
   CDRL; verify distribution and export-control markings on the index *and*
   every element with the [PPL](ppl.md).
4. `make one T=templates/engineering/tdp/tdp-index`; reissue per delivery
   event, matched revision-for-revision by the binder.

### `\ChangeRecord` discipline (every document, every role)

1. Every `dodacqdoc`/`dodacqspec` template carries
   `\ChangeRecord{version}{date}{description}{author}` entries rendered by
   `\makerecordofchanges` — one row per issued version, appended, never
   rewritten.
2. Enforce at CCB: `\DocVersion` and `\DocDate` on the title page must match
   the latest change-record row; descriptions say *what changed and why*
   ("§3.2 updated per ECP-0042"), not "updated".
3. Draft versions are 0.x; the signed baseline is 1.0; re-signature after
   change is a new whole or point version per your CMP rules.
4. When you countersign or file any document, diff its change record against
   the CM system of record — the document is a view of the baseline, not
   the baseline itself.

## Quality bar — most-rejected findings

- CMP baselines with no establishing event or named change authority;
  Class I/II criteria vague enough to argue about.
- TDP index rows without delivered files (or files without rows); revision
  letters disagreeing with title blocks; a hand-edited `tdp-index.csv` that
  no longer matches the PDM/PLM system.
- Binder that doesn't match the controlled index revision-for-revision;
  placeholder pages left in; restrictive legends cropped or overprinted on
  imported drawings; binder PDF delivered without the native files.
- Claimed TDP type (conceptual/developmental/production) not matching actual
  contents.
- IUID item list unreconciled with the CLIN structure and DFARS clause
  criteria; marking method contradicting the released drawing note; UII
  construct never validated with a scanned sample.
- Change records that skip versions, rewrite history, or disagree with the
  title-page `\DocVersion`/`\DocDate`.
- Data Management Strategy deliverable table inconsistent with the current
  CDRL or the IP Strategy rights positions; no marking-challenge process.
- PCA opened without FCA closure evidence or with unincorporated approved
  changes outstanding.

## Handoffs

- **From the [HW lead](hw.md):** released drawings, SCDs, associated lists,
  QAP for the TDP — carried at the CCB and TDP delivery reviews. **To HW:**
  numbering/revision/marking rules and validation findings.
- **From the [SW lead](sw.md):** SVDs and baseline tags — you review the
  SVD; carried at the CCB and release syncs. **To SW:** CM constraints for
  the SDP CM section.
- **To/from the [KO](ko.md):** DMS-driven CDRL structure, TDP option
  worksheet, rights-matrix data; the KO owns assertions and delivery
  enforcement — carried at RFP working sessions and delivery acceptance.
- **To/from the [PPL](ppl.md):** marking verification on the TDP and data
  deliveries — you are each other's enforcement partner; carried at delivery
  reviews.
- **From the [CE](ce.md):** baseline-defining documents (specs, ICDs) for
  control — you review their identifiers; carried at technical reviews and
  the CCB. **To the CE:** configuration status accounting and audit
  readiness for SVR/PCA.
- **To the [PSM](psm.md):** IUID plan and item data for DMSMS/provisioning,
  at the sustainment IPT.
- **To the [PM](pm.md):** CMP and DMS for review, PCA results and the
  product-baseline recommendation at the production decision.
