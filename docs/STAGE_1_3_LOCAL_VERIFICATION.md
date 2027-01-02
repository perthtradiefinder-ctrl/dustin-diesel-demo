# Dustin & Diesel — Stage 1–3 Local Verification

## Purpose

Use this runbook to prove the reconstructed Dustin & Diesel database can rebuild from the committed repository without modifying any linked/live database.

This is a verification step only. It does not authorise Stage 4 UI work by itself.

## Safety boundary

Run only from:

- repository: `perthtradiefinder-ctrl/dustin-diesel-demo`
- expected Dustin & Diesel project ref when a local link exists: `qalqydxztrmujbzixulr`

The verifier stops if the Git origin is unrelated or if local Supabase state points at a different project ref.

The verifier does **not** run:

- `supabase db push`
- `supabase db reset --linked`
- remote seed/reset operations
- deployment commands

## Requirements

- Git checkout of the Dustin & Diesel repository
- Supabase CLI
- Docker running locally
- committed `supabase/migrations/`
- committed `supabase/seed.sql`
- `supabase/seed/seed_expectations.json`
- `supabase/tests/database/stage_1_3_acceptance.test.sql`

## Run

From the repository root:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\verify_stage_1_3_local.ps1
```

If the local Supabase stack is already running:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\verify_stage_1_3_local.ps1 -SkipStart
```

## What it proves

The verifier must complete all of these in one run:

1. confirm the Git repository safety boundary;
2. refuse unrelated local Supabase project state;
3. rebuild the local database from committed migrations;
4. run the committed deterministic seed;
5. run the Stage 1–3 pgTAP suite;
6. run ERROR-level database lint;
7. write timestamped evidence under `docs/stage-1-3-verification/`.

A successful local run proves repository reproducibility for the isolated local environment.

## What it does not prove

A local PASS does not by itself prove parity with the controlled live Dustin & Diesel database and does not replace the live Supabase security advisor check.

Final Stage 1 acceptance still requires:

- comparison against the controlled `Dustin-Diesel-Demo` baseline;
- security-advisor review on the correct Dustin & Diesel project;
- no unresolved critical security defect;
- the existing Stage 1–3 acceptance controls to remain green.

Do not use `trade-quote-bot` or another Supabase project as a substitute.

## Expected deterministic baseline

The committed expectations file is authoritative for executable counts. Current key expectations are:

- 50 synthetic people;
- 54 work items;
- 50 Ready Checks;
- 6 demo application users;
- all six approved demo roles represented;
- synthetic candidate IDs only;
- Ready, Blocked and exception/freshness scenarios present.

## After PASS

Record the evidence path and results in `docs/BUILD_JOURNAL.md`.

Only after the final Stage 1–3 gate is accepted should the build move to the operational UI: Dashboard, People, Work Queue, Candidate Ready Check, Matrix, Close-Out, Permits and Handover.
