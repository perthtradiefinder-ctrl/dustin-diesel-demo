# Dustin & Diesel — Controlled Supabase Baseline Capture

## Purpose

The live Dustin & Diesel Supabase project existed before the dedicated `dustin-diesel-demo` repository. The database therefore contains already-applied migrations whose original SQL files are not present in this repository.

This runbook captures the **current live custom schema** into version control without copying data from unrelated projects and without performing a destructive remote reset.

## Locked targets

- GitHub repository: `perthtradiefinder-ctrl/dustin-diesel-demo`
- Supabase organisation: `Dustin & Diesel`
- Supabase project: `Dustin-Diesel-Demo`
- Project ref: `qalqydxztrmujbzixulr`
- Region: `ap-southeast-2`
- Plan: Free

Never use `trade-quote-bot`, the `trade-quote-agent` organisation, `trainer-paperwork-tools`, or any unrelated repository/project as a source or target.

## Why `db dump` is used instead of `db pull`

For this reconciliation, capture must be read-only against the remote schema history. `supabase db pull` can update remote migration-history bookkeeping. The capture script instead uses `supabase db dump --linked` for the `public` and `private` schemas and writes the dump locally.

The remote database is **not reset**, **not seeded**, and **not pushed to** by the capture script.

## Migration reconstruction strategy

The remote migration history is known, but the original SQL migration files pre-date the dedicated repository.

To preserve compatibility with that existing history:

1. The complete current custom schema is captured into the earliest known remote migration version:
   `20260826034200_stages_1_3_core.sql`.
2. Each subsequent already-applied remote version is represented locally by a clearly documented no-op placeholder.
3. Future changes use new migration timestamps after the last known remote version.
4. Synthetic demo data is not dumped from the remote project. `supabase/seed.sql` calls the deterministic `public.dd_reset_demo()` function captured in the schema.

This is a **reconstruction baseline**, not a claim that the consolidated first migration contains the original historical SQL from 26 August.

## Run from Codex Local

Open the local `Dustin Diesel Demo` repository in Codex and keep **Work in → Local** selected.

Before running, ensure:

- the repo origin is `perthtradiefinder-ctrl/dustin-diesel-demo`;
- `AGENTS.md` is readable plain-text Markdown;
- Supabase CLI is installed;
- you can authenticate to the Dustin & Diesel Supabase account;
- Docker Desktop is running if you want the script to prove a clean local rebuild immediately.

Run from the repository root:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\capture_supabase_baseline.ps1
```

If Supabase asks for a database password, type it **directly into the terminal prompt**. Do not put the password in Codex/ChatGPT, a script, Git, `.env`, documentation, or a screenshot.

## Safety behaviour

The script stops if:

- `AGENTS.md` is missing;
- Git origin is not the Dustin & Diesel repo;
- an unrelated repo name is detected;
- the expected Supabase project cannot be confirmed;
- existing migration SQL files are present unexpectedly;
- schema dump or lint fails.

The script deliberately does **not** run:

```text
supabase db push
supabase db reset --linked
supabase db push --include-seed
```

Those commands could change the remote database and are outside this capture step.

## Expected outputs

After a successful run:

```text
supabase/
├── config.toml
├── migrations/
│   ├── 20260826034200_stages_1_3_core.sql
│   ├── 20260826034226_stages_1_3_security.sql
│   ├── ... historical version placeholders ...
│   └── 20260829172822_stage_1_3_post_lint_acceptance.sql
└── seed.sql

docs/baseline-capture/
├── BASELINE_CAPTURE_STATUS.md
├── projects-list.txt
├── migration-list.txt
├── linked-db-lint.txt
└── local-db-lint.txt   # only when Docker/local rebuild runs
```

## Acceptance gate

Baseline capture is only fully accepted when all of the following are true:

- remote schema dump completed from `qalqydxztrmujbzixulr`;
- local migration versions align with the known remote migration versions;
- no real-data dump was used;
- deterministic `dd_reset_demo()` remains the seed mechanism;
- linked error-level DB lint passes;
- a clean local `supabase db reset` succeeds, **or** an isolated paid/free Supabase branch is explicitly approved and used for rebuild verification;
- post-rebuild Stage 1–3 acceptance tests pass;
- Supabase security advisor remains clear of unresolved security warnings.

Do not run a destructive rebuild against the live `Dustin-Diesel-Demo` project to prove this gate.
