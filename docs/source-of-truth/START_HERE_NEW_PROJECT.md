# START HERE — Dustin & Diesel Training Operations

## Purpose

This is the controlled entrypoint for new Dustin & Diesel build sessions.

The repository is dedicated to the Dustin & Diesel training-operations demonstration. Do not use another project, repository, database or deployment as a substitute source.

## Locked demonstration configuration

- Brand: Dustin & Diesel
- Trainer: Mak
- Site: Perth Training
- Data: synthetic only
- Authoritative client systems remain authoritative for final training, competency, site-access and RTO records.

## Read order

Read these files before changing the build:

1. `00_Dustin_Diesel_Knowledge_Base_Index.md`
2. `01_Dustin_Diesel_Product_Brief.md`
3. `02_Ozland_Workflow_Reference_Sanitised.md`
4. `03_Dustin_Diesel_Dashboard_Functional_Spec.md`
5. `04_Dustin_Diesel_Integration_Catalogue.md`
6. `05_Dustin_Diesel_Security_Demo_Data_and_Governance.md`
7. `06_Dustin_Diesel_ROI_and_Pilot_Measurement.md`
8. `07_Dustin_Diesel_Project_Build_Instructions.md`
9. `08_Scrape_Manifest_and_Source_Register.md`
10. `09_Dustin_Diesel_Build_Control.md`
11. `10_Dustin_Diesel_State_and_Authority_Control.md`
12. `11_Dustin_Diesel_Demo_Seed_and_Test_Spec.md`
13. `12_Dustin_Diesel_Stage_1_3_Acceptance_Control.md`

Sources 00–08 were restored from the consolidated Dustin & Diesel knowledge pack on 8 September 2026. Sources 09–12 were created on 8 September 2026 as repository implementation controls derived from 00–08, `AGENTS.md`, the current migration baseline and current acceptance tests. They are not represented as recovered historical client documents.

## Current build position

The repository already contains a reconstructed Supabase schema covering the current synthetic Dustin & Diesel database state, including later historical Stage 4–10 database objects. The current Stage 1–3 acceptance test checks core tables, deterministic population, site scoping, role representation, reset privilege, SECURITY DEFINER exposure and forbidden workflow transitions.

Stage 1 remains **CONDITIONAL** until the reconstructed migrations are replayed from scratch in an isolated empty Dustin & Diesel Supabase environment and compared against the controlled baseline.

Stage 2 synthetic population and Stage 3 role/security behaviour have previously passed against the controlled Dustin & Diesel environment, but must be re-proven after a clean rebuild before the foundation is called fully reproducible.

## Current authorised build gate

The immediate gate is:

1. keep the source-of-truth pack in this repository;
2. preserve the reconstructed migration baseline;
3. rebuild it in an isolated empty Dustin & Diesel database;
4. seed only synthetic data;
5. run the Stage 1–3 acceptance test and security advisor;
6. compare expected structure and deterministic counts;
7. record the result;
8. only then approve new application/UI work.

Do not reset or rebuild the live Dustin-Diesel-Demo project for proof.

## Resource isolation

Controlled Dustin & Diesel resources documented by the repository:

- GitHub: `perthtradiefinder-ctrl/dustin-diesel-demo`
- Supabase organisation: Dustin & Diesel
- Supabase project: Dustin-Diesel-Demo
- documented project ref: `qalqydxztrmujbzixulr`

Never operate on `trade-quote-bot`, `trade-quote-agent`, `trainer-paperwork-tools`, QuickQuote or any unrelated resource while executing Dustin & Diesel instructions.

If the connected Supabase account does not expose the documented Dustin & Diesel project, stop database work. Do not substitute another visible project.

## Human-decision boundary

Dustin & Diesel may coordinate administrative workflow, completeness, readiness evidence, alerts, routing and audit records. It must not independently decide competency, assessment pass/fail, safe operation, site access, work authorisation, assessor professional judgement or disciplinary/employment action.

Required human decisions remain explicit records by authorised roles.

## Product direction after the foundation gate

Once Stage 1–3 reproducibility passes, continue the stripped-down first-release sequence from source 07:

- Work Queue and state transitions
- Candidate Ready Check
- People profile
- Dashboard counters and priority queue
- pathway trackers and permit hours
- Close-Out
- Matrix
- Handover and practical reports
- mocked/import-first integration adapters
- security and audit review
- presentation polish after end-to-end workflow testing

Do not expand into payroll, recruitment, HRIS, mine-production, autonomous assessment, autonomous site access or live vendor write-back as part of the first release.
