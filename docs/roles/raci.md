# Master RACI matrix

Generated from raci.csv by scripts/gen-role-docs.sh — edit the CSV, not this file.
Roles: PM PA BFM KO PSM PPL CE HW SW TE CY SE CDM (see docs/roles/README.md).

| Template | Owner | Contributors | Reviewers | Trigger | Pathways |
|---|---|---|---|---|---|
| `templates/briefings/desk-cards/ce` | CE | PA |  | reference card (generated from raci.csv) | all |
| `templates/briefings/desk-cards/cy` | CY | PA |  | reference card (generated from raci.csv) | all |
| `templates/briefings/desk-cards/ko` | KO | PA |  | reference card (generated from raci.csv) | all |
| `templates/briefings/desk-cards/pm` | PM | PA |  | reference card (generated from raci.csv) | all |
| `templates/briefings/desk-cards/psm` | PSM | PA |  | reference card (generated from raci.csv) | all |
| `templates/briefings/desk-cards/te` | TE | PA |  | reference card (generated from raci.csv) | all |
| `templates/briefings/minutes` | PA | PM CE | PM | as needed | all |
| `templates/briefings/quad-chart` | PA | PM | PM | recurring status battle rhythm | all |
| `templates/briefings/review-deck` | PM | CE PA | CE | milestone and decision reviews | all |
| `templates/contracting/acq-plan` | KO | PM BFM | PM | pre-solicitation | all |
| `templates/contracting/df-memo` | KO | PM | PM | per contract action | all |
| `templates/contracting/ja` | KO | PM CE | PM | pre-award (other than full and open) | all |
| `templates/contracting/market-research` | KO | PM CE PSM | PM | pre-solicitation | all |
| `templates/contracting/pws` | KO | CE PSM TE | PM | solicitation development | all |
| `templates/contracting/qasp` | KO | PSM TE | PM | contract award | all |
| `templates/contracting/rfi` | KO | PM CE | PM | market research | all |
| `templates/contracting/rfp-lm` | KO | PM CE BFM | PM | solicitation development | all |
| `templates/contracting/soo` | KO | PM CE | PM | solicitation development | all |
| `templates/contracting/sow` | KO | CE CDM TE | PM | solicitation development | all |
| `templates/contracting/ssp` | KO | PM CE BFM | PM | pre-RFP release | all |
| `templates/core/adm` | PM | PA | CE | each decision point (drafted for MDA) | all |
| `templates/core/apb` | PM | BFM PA CE | BFM CE | Milestone B (updates on breach) | MCA |
| `templates/core/as` | PM | KO CE PSM BFM PPL | CE KO | Milestone A; updated each milestone | all |
| `templates/core/conops` | PM | CE TE | CE | pre-Milestone A (sponsor-owned; PMO-drafted) | all |
| `templates/core/data-mgmt-strategy` | CDM | CE KO PPL | PM | Milestone A with IP Strategy | all |
| `templates/core/de-ms-plan` | CE | SW TE CDM | PM | Milestone A | MCA MTA SWP |
| `templates/core/hsi-plan` | SE | CE PSM TE | PM CE | Milestone B | MCA |
| `templates/core/ip-strategy` | PM | KO CDM CE | KO | Milestone A; updated each milestone | all |
| `templates/core/isp` | CE | SW CY TE | PM | Milestone B | MCA DBS |
| `templates/core/lcsp` | PSM | CE BFM PM | PM CE | Milestone B; updated each milestone | MCA MTA |
| `templates/core/lmdp` | PM | CE TE | CE | Milestone B (Component intel-dependent) | MCA |
| `templates/core/peshe` | SE | CE PSM | PM CE | Milestone B | MCA |
| `templates/core/ppp` | PPL | CE CY KO SW HW | PM CE | every milestone and major review | all |
| `templates/core/rio` | PM | CE PA TE | CE | Milestone A; then continuous | all |
| `templates/core/sep` | CE | TE SE SW HW CDM | PM | every milestone | MCA MTA |
| `templates/core/ssra` | CE | TE | PM | Milestone B | MCA |
| `templates/core/temp` | TE | CE CY PM | PM CE | Milestone B; updated each phase | MCA MTA |
| `templates/core/tra-report` | CE | HW SW | PM | Milestone B (statutory for MDAPs) | MCA |
| `templates/cost/aoa-report` | BFM | CE PM TE | PM | pre-Milestone A | MCA DBS |
| `templates/cost/aoa-study-plan` | BFM | CE PM | PM | Materiel Development Decision | MCA DBS |
| `templates/cost/bca` | BFM | PSM | PM | as needed (product support decisions) | all |
| `templates/cost/card` | BFM | CE PSM SW HW | PM CE | each milestone estimate cycle | MCA |
| `templates/cost/evm-analysis` | PA | BFM | PM | monthly/quarterly after award | MCA MTA |
| `templates/cost/igce` | BFM | KO CE | KO PM | per contract action | all |
| `templates/cost/imp` | PA | CE PM | PM CE | contract award | MCA MTA |
| `templates/cost/ims` | PA | CE PM | PM CE | contract award; updated at each milestone and monthly for status | MCA MTA |
| `templates/cost/manpower-estimate` | BFM | PSM SE | PM | Milestone B (statutory for MDAPs) | MCA |
| `templates/cost/msar-input` | PA | BFM PM | PM | annual (President's Budget cycle) | MCA |
| `templates/cost/wbs` | PA | CE BFM | PM CE | Milestone A / contract award | MCA MTA |
| `templates/dbs/cip` | PM | CE SW BFM | CE | BCAC phase gates | DBS |
| `templates/dbs/cns` | PM | CE BFM | CE | BCAC start | DBS |
| `templates/engineering/cyber/acd` | CY | TE | CE PM | adversarial DT&E per TEMP | all |
| `templates/engineering/cyber/cato-sbom` | CY | SW CDM | CE | continuous (per release) | SWP |
| `templates/engineering/cyber/conmon` | CY | SW | CE PM | post-ATO continuous | all |
| `templates/engineering/cyber/ctt-report` | CY | TE CE | PM | early DT&E (mission-based cyber risk) | all |
| `templates/engineering/cyber/cvi` | CY | TE | CE | cooperative vulnerability DT&E | all |
| `templates/engineering/cyber/poam` | CY | SW CE | PM | continuous after assessment | all |
| `templates/engineering/cyber/sap` | CY | TE | CE | pre-assessment | all |
| `templates/engineering/cyber/sar` | CY | TE | CE PM | assessment complete | all |
| `templates/engineering/cyber/ssp` | CY | CE SW HW | PM | Milestone B / pre-ATO | all |
| `templates/engineering/cyber/temp-cyber-annex` | CY | TE | CE PM | with TEMP | MCA MTA SWP |
| `templates/engineering/design/analysis-report` | HW | CE SE | CE | PDR/CDR evidence | all |
| `templates/engineering/design/hdd` | HW | CE CDM | CE | PDR/CDR | all |
| `templates/engineering/design/mass-properties` | HW | CE | CE | CDR onward (vehicles) | MCA MTA |
| `templates/engineering/design/sad` | SW | CE CY | CE | pre-PDR | MCA SWP |
| `templates/engineering/design/sdd` | SW | CY | CE | CDR | all |
| `templates/engineering/design/srs` | SW | CE TE CY | CE | SRR through PDR | all |
| `templates/engineering/design/trade-study` | CE | HW SW BFM | PM | as needed (design decisions) | all |
| `templates/engineering/interfaces/icd` | CE | HW SW | CDM | PDR/CDR | all |
| `templates/engineering/interfaces/irs` | CE | SW HW | CDM | SRR through PDR | all |
| `templates/engineering/reviews/cdr` | CE | HW SW TE SE CDM | PM | Critical Design Review | MCA MTA |
| `templates/engineering/reviews/pca` | CDM | CE HW | PM | Physical Configuration Audit | MCA MTA |
| `templates/engineering/reviews/pdr` | CE | HW SW TE SE CDM | PM | Preliminary Design Review | MCA MTA |
| `templates/engineering/reviews/prr` | CE | HW PSM | PM | Production Readiness Review | MCA MTA |
| `templates/engineering/reviews/sfr` | CE | HW SW TE SE CDM | PM | System Functional Review | MCA MTA |
| `templates/engineering/reviews/srr` | CE | HW SW TE SE CDM | PM | System Requirements Review | MCA MTA SWP |
| `templates/engineering/reviews/svr` | CE | TE CDM | PM | System Verification Review / FCA | MCA MTA |
| `templates/engineering/reviews/trr` | TE | CE SW | PM CE | Test Readiness Review | all |
| `templates/engineering/safety-reliability/cmp` | CDM | CE | PM | Milestone A/B | all |
| `templates/engineering/safety-reliability/fmeca` | SE | HW SW | CE | PDR/CDR | all |
| `templates/engineering/safety-reliability/mra` | HW | PSM SE | CE PM | pre-Milestone C | MCA MTA |
| `templates/engineering/safety-reliability/rm-report` | SE | HW SW | CE | PDR/CDR; updated with test data | all |
| `templates/engineering/safety-reliability/shra` | SE | HW SW TE | CE PM | continuous per MIL-STD-882E | all |
| `templates/engineering/safety-reliability/tpm-report` | CE | HW SW SE | PM | recurring (program battle rhythm) | all |
| `templates/engineering/software/sdp` | SW | CE CDM CY | CE | pre-SRR / contract start | all |
| `templates/engineering/software/std` | SW | TE | TE | pre-test execution | all |
| `templates/engineering/software/stp` | SW | TE CY | CE TE | pre-software qualification | all |
| `templates/engineering/software/str` | SW | TE | TE CE | post-test | all |
| `templates/engineering/software/svd` | SW | CDM | CDM CE | each software release | all |
| `templates/engineering/specs/item-spec` | CE | HW SW | CDM | PDR/CDR (allocated/product baseline) | all |
| `templates/engineering/specs/sss` | CE | TE HW SW | PM CDM | SFR (functional baseline) | all |
| `templates/engineering/sustainment/cla-dsor` | PSM | BFM | PM | Milestone B/C | MCA MTA |
| `templates/engineering/sustainment/cpcp` | SE | HW PSM | CE | Milestone B | MCA |
| `templates/engineering/sustainment/demil-disposal` | PSM | SE | PM | Milestone C onward | all |
| `templates/engineering/sustainment/dmsms` | PSM | HW CDM | CE | Milestone B onward | all |
| `templates/engineering/sustainment/lora` | PSM | HW SE | CE | EMD phase | MCA MTA |
| `templates/engineering/sustainment/training-plan` | PSM | SE TE | PM | Milestone C / fielding | all |
| `templates/engineering/tdp/associated-lists` | HW | CDM | CE | CDR through PCA | MCA MTA |
| `templates/engineering/tdp/binder` | CDM | HW CE | CE | TDP delivery events | MCA MTA |
| `templates/engineering/tdp/iuid-plan` | CDM | PSM HW | CE | Milestone C / production | MCA MTA |
| `templates/engineering/tdp/mgmt-validation` | CDM | HW KO | CE | TDP delivery and validation | MCA MTA |
| `templates/engineering/tdp/option-worksheet` | CDM | KO CE | PM | RFP development | MCA MTA |
| `templates/engineering/tdp/packaging` | PSM | HW | CE | production/fielding | MCA MTA |
| `templates/engineering/tdp/qap` | HW | SE TE | CE | CDR onward | MCA MTA |
| `templates/engineering/tdp/rights-matrix` | KO | CDM PM | PM | proposal evaluation / TDP delivery | all |
| `templates/engineering/tdp/scd` | HW | CE CDM | CE | CDR onward | MCA MTA |
| `templates/engineering/tdp/tdp-index` | CDM | HW SW | CE | CDR through PCA | MCA MTA |
| `templates/engineering/verification/test-plan` | TE | CE SW HW CY | CE PM | pre-TRR | all |
| `templates/engineering/verification/test-procedure` | TE | SW HW | CE | pre-TRR | all |
| `templates/engineering/verification/test-report` | TE |  | CE PM | post-test | all |
| `templates/engineering/verification/vcrm` | CE | TE | PM | SFR onward (living document) | all |
| `templates/mca/milestone-checklist` | PA | PM | PM | each milestone | MCA |
| `templates/mca/should-cost` | PM | BFM | BFM | Milestone B/C | MCA |
| `templates/mta/acq-strategy` | PM | KO CE BFM | CE KO | MTA initiation | MTA |
| `templates/mta/rapid-fielding-plan` | PM | PSM CE | CE | MTA initiation (fielding path) | MTA |
| `templates/mta/rapid-prototyping-plan` | PM | CE TE | CE | MTA initiation (prototyping path) | MTA |
| `templates/mta/transition-plan` | PM | CE PSM BFM | CE | before 5-year MTA limit | MTA |
| `templates/services/acq-strategy` | PM | KO PSM | KO | services acquisition planning | SVC |
| `templates/swp/acq-strategy` | PM | SW KO CY | CE | SWP planning phase | SWP |
| `templates/swp/cns` | PM | SW CE | CE | SWP start | SWP |
| `templates/swp/roadmap` | SW | PM | PM | continuous (each planning increment) | SWP |
| `templates/swp/user-agreement` | PM | SW | CE | SWP planning phase | SWP |
| `templates/swp/value-assessment` | PM | SW BFM | BFM | annual | SWP |
| `templates/uca/assessment-disposition` | PM | TE PSM | CE | post-fielding assessment | UCA |
| `templates/uca/coa-analysis` | PM | CE BFM | CE BFM | urgent need validated | UCA |
