# Program Protection Lead / Security Manager — template guide

**Role snapshot.** The Program Protection Lead (PPL) owns the Program
Protection Plan and its appendices, and — uniquely among the roles in this
library — carries a standing advisory duty to every other role: CUI marking,
distribution statements, and export-control legends on *all* program documents.
Program protection applies on every AAF pathway; the PPP is a milestone/major-
review document on MCA and a tailored equivalent elsewhere. DAWIA alignment:
Engineering and Technical Management for the technology-protection analysis,
paired with Component security-professional certification (e.g., SPēD) for the
security-manager half. *Map this to your organization:* the PPL may be an
engineer with a security hat, or a security specialist supported by the
[CE](ce.md); anti-tamper and SCRM sub-leads may exist on larger programs.
Component-dependent flags: whether the PPL or the [CY lead](cy.md) owns the
Cybersecurity Strategy appendix varies — `raci.csv` keeps the PPP under PPL
with CY as contributor; if your Component reverses that, note it in the PPP
change record rather than forking the structure.

## Documents you own

You own one document — but it is a statutory one with four appendices and a
tentacle into every contract.

<!-- BEGIN GENERATED: own -->
| Template | Contributors | When | Pathways |
|---|---|---|---|
| `templates/core/ppp` | CE CY KO SW HW | every milestone and major review | all |
<!-- END GENERATED: own -->

The PPP (`templates/core/ppp`) is due at every milestone and major review, and
its appendices live as separate files in the template directory:
`appendix-ca.tex` (Criticality Analysis), `appendix-scrm.tex` (Supply Chain
Risk Management), `appendix-at.tex` (Anti-Tamper), and `appendix-css.tex`
(Cybersecurity Strategy). You integrate contributions from the [CE](ce.md),
[CY](cy.md), [KO](ko.md), [SW](sw.md), and [HW](hw.md) leads and route for PM
and CE review before MDA approval. Beyond the PPP, your "ownership" of CUI
marking practice is advisory: every template in this library carries a
distribution-statement block and optional CUI machinery, and you are the role
that tells each owner which settings are right.

## Documents you contribute to

<!-- BEGIN GENERATED: contrib -->
| Template | Owner | When |
|---|---|---|
| `templates/core/as` | PM | Milestone A; updated each milestone |
| `templates/core/data-mgmt-strategy` | CDM | Milestone A with IP Strategy |
<!-- END GENERATED: contrib -->

### Which sections you write

- **Acquisition Strategy** (`templates/core/as`): the program-protection
  summary — CPI, key protection measures, and the PPP status — consistent
  with the PPP of record.
- **Data Management Strategy** (`templates/core/data-mgmt-strategy`): the
  controlled-information handling content — how CUI in deliverables is
  identified, marked, stored, and challenge-verified.

### The advisory lane (every document, every role)

Not a `raci.csv` row, but a real duty: before any document in this library is
signed, you advise its owner on (a) the correct distribution statement and
reason, (b) whether the `cui` class option applies and with what category and
dissemination control, and (c) portion-marking of mixed-sensitivity sections.
Bake this into the review flow — a marking check at document kickoff and again
at `final` compile — rather than a rescue at signature time.

## Documents you review or sign

<!-- BEGIN GENERATED: review -->
| Template | Owner | When |
|---|---|---|
<!-- END GENERATED: review -->

An empty table is expected — `raci.csv` assigns the PPL no formal review seat.
In practice most programs give the PPL a marking-review gate on outgoing
documents; that gate is Component-dependent and procedural, so it is not
encoded in the CSV. Your review standard when you exercise it: markings match
content (not habit), the designation block names a real controlling office,
and limited-distribution documents cite a reason and date.

## Lifecycle timeline (MCA, with MTA/SWP notes)

1. **Pre-MS A:** initial Criticality Analysis with the [CE](ce.md) as the
   architecture forms; draft PPP for Milestone A. Sequencing advice: start
   the CA before the Acquisition Strategy is final, because the AS
   program-protection summary and the [KO](ko.md)'s solicitation flow-downs
   both depend on it.
2. **RFP development:** protection flow-downs (SCRM clauses, CUI handling,
   anti-tamter requirements) into the SOW/CDRL with the [KO](ko.md); marking
   guidance to every document owner writing solicitation material.
3. **Milestone B:** full PPP update — CA refreshed, SCRM appendix matured
   against the actual supplier base, Cybersecurity Strategy appendix
   coordinated with the [CY lead](cy.md) and the CISO/AO chain, AT appendix
   dispositioned (even if the disposition is "no AT required").
4. **PDR/CDR:** CA re-run against the maturing design — critical components
   move as the design does; feed changes to the [HW](hw.md)/[SW](sw.md)
   leads and the SCRM watch list.
5. **Milestone C / production:** SCRM emphasis shifts to the production
   supply chain; verify TDP and delivered-data markings with the
   [CDM](cdm.md).
6. **Every milestone and major review:** PPP updated and re-approved — it is
   never "done."
7. **MTA:** same PPP obligation on a compressed clock (DoWI 5000.83 applies
   regardless of pathway); tailor depth, not existence. **SWP:** protection
   rides the cATO/SBOM evidence stream — coordinate the software-assurance
   content with the [SW](sw.md) and [CY](cy.md) leads each release.

## Workflows

### PPP and appendices (`templates/core/ppp`)

1. Copy the directory. PPPs are normally CUI at minimum: compile with
   `\documentclass[mca,cui]{dodacqdoc}` and set `\CUIControlledBy{...}`,
   `\CUICategory{CTI}`, `\CUIDissem{FEDCON}` (adjust category/dissemination
   to your content). Set `\DistributionStatement{D}` (or as directed) with
   `\DistributionDetails{reason}{date}{controlling office}`.
2. Task the appendices: CA to yourself + CE, SCRM to yourself + KO, CSS to
   the [CY lead](cy.md), AT to the AT lead or disposition it. They are
   separate `.tex` files — contributors can work them in parallel.
3. Map every CPI/critical component to at least one countermeasure; verify
   the contract flow-down table against the current CDRL with the KO.
4. Check the outline against the current PPP Outline & Guidance version (see
   the AAF change log) — reviewers check this first.
5. `make one T=templates/core/ppp`; compile with `final`; route signatures
   (PM, PEO, MDA per the template's signature block).

### Marking advisory (any template, any owner)

1. At document kickoff, decide with the owner: distribution statement
   (`\DistributionStatement{A..F}` — A needs no details; all others need
   `\DistributionDetails`), and whether the `cui` class option applies. The
   option adds the banner and designation block; the fields come from
   `\CUIControlledBy`, `\CUICategory`, `\CUIDissem` (see `docs/usage.md`).
2. For mixed documents, portion-mark with `\pmark{CUI}{text}` and
   `\umark{text}` so sensitivity is per-paragraph, not per-document.
3. For briefings on the beamer theme, set `\DeckMarking{CUI}` (or leave
   unset).
4. At `final` compile, re-verify: banner, designation block, distribution
   statement, and any export-control legend all present and mutually
   consistent.

## Quality bar — most-rejected findings

- PPP outline drifted from the current PPP Outline & Guidance version.
- CPI or critical components with no mapped countermeasure, or a Criticality
  Analysis older than the last program event.
- Cybersecurity Strategy appendix not coordinated with the CISO/AO chain
  before submission.
- Contract flow-down table that disagrees with the current CDRL list.
- Documents marked CUI out of habit with no category/dissemination basis —
  or genuinely controlled content with no designation block at all.
- Distribution statements B–F missing the reason/date/controlling-office
  details; statement letter inconsistent with the document's actual content.
- Mixed-sensitivity documents with no portion markings, forcing the whole
  document to the highest level.
- SCRM appendix listing risks with no supplier-specific mitigations or
  monitoring plan.

## Handoffs

- **From the [Chief Engineer](ce.md):** architecture and critical-function
  decomposition for the CA — carried at the SEP technical reviews and CA
  working sessions. **To the CE:** protection-driven design constraints.
- **From the [CY lead](cy.md):** the Cybersecurity Strategy appendix and RMF
  status — carried at the cyber working group. **To CY:** CPI list to focus
  assessment scope.
- **From the [HW](hw.md)/[SW](sw.md) leads:** parts provenance, software
  assurance and SBOM inputs for SCRM and the CSS appendix — carried at
  design reviews and each SWP release sync.
- **To the [KO](ko.md):** SCRM and CUI flow-down language for the SOW and
  CDRLs — carried at RFP working sessions. **From the KO:** the awarded
  clause set, to keep the PPP flow-down table honest.
- **To every role (including [PA](pa.md), [BFM](bfm.md), [CDM](cdm.md),
  [PSM](psm.md), [TE](te.md)):** marking determinations at document kickoff;
  the [CDM](cdm.md) is your enforcement partner for markings on the TDP and
  data deliveries.
- **To the [PM](pm.md):** the PPP for signature and the protection story at
  every milestone review.
