# Dustin & Diesel Build Control

Status: repository implementation control created 8 September 2026.

Authority: derived from sources 00–08, `AGENTS.md`, the reconstructed migration baseline and current Stage 1–3 acceptance test. This is not a recovered client procedure.

## Mission

Keep the Dustin & Diesel demo build controlled, reproducible and isolated while proving the trainer-assessor workflow with synthetic data only.

## Approved resources

- Repository: `perthtradiefinder-ctrl/dustin-diesel-demo`
- Demo brand: Dustin & Diesel
- Demo trainer: Mak
- Demo site: Perth Training
- Synthetic candidate identifier pattern: `DD-DEMO-*`

Database work is permitted only when the connected target is the documented Dustin & Diesel Supabase environment or an explicitly isolated Dustin & Diesel verification environment.

Never substitute an unrelated visible project.

## Current gate status

### Stage 1 — Database foundation

**CONDITIONAL**

The repository contains a reconstructed current-schema migration baseline, but the final reproducibility gate still requires a clean rebuild in an isolated empty Dustin & Diesel database.

### Stage 2 — Synthetic population

**Previously PASS; revalidation required after clean rebuild**

Known deterministic baseline:

- 50 synthetic people
- 54 work items
- 6 demo application users
- six approved active demo roles
- synthetic candidate code pattern
- scenario coverage for Ready, Blocked and exception requirements

### Stage 3 — Roles and security

**Previously PASS; revalidation required after clean rebuild**

Approved roles:

1. Trainer Assessor
2. Training Administrator
3. Manager / Approver
4. Supervisor / Manager Viewer
5. Read Only / Auditor
6. Demo Administrator

## Build hold

Do not start new UI/application feature work until Stage 1 receives final PASS through isolated rebuild proof.

Historical Stage 4–10 migration files already present in the repository are part of the reconstructed database state. Their presence does not itself authorise new Stage 4+ development.

## Required clean-rebuild sequence

1. Confirm the target is an isolated Dustin & Diesel environment.
2. Confirm no real worker or client records are present.
3. Apply the repository migrations from an empty database.
4. Run the repository seed entrypoint.
5. Confirm deterministic baseline counts and synthetic identifier rules.
6. Run `supabase/tests/database/stage_1_3_acceptance.test.sql`.
7. Confirm security advisor has no unresolved security warnings.
8. Check RLS coverage, role/site isolation and privileged reset exposure.
9. Record actual results, environment and migration head.
10. Mark Stage 1 PASS only if every required assertion succeeds.

Do not use the live project as the destructive clean-rebuild target.

## Change rules

For each change:

- use an isolated branch or PR;
- read the source hierarchy first;
- preserve the workflow and human-decision boundaries;
- add or update tests for changed behaviour;
- never use real candidate data in fixtures;
- keep source system and data-freshness metadata visible;
- fail closed when required evidence is missing, stale or unverifiable;
- do not use documentation changes to conceal an untested implementation change;
- do not merge a migration that has not been replayed against an empty isolated database.

## Cost rule

Do not create paid infrastructure or paid Supabase branches without explicit owner approval after the cost has been shown.

A free/local verification route is preferred when available.

## Integration rule

The first product must work without live vendor credentials.

Use this order:

1. synthetic fixtures;
2. controlled CSV/import mode;
3. approved read-only adapter;
4. secure document/file routing;
5. write-back only in a later explicitly approved phase.

A sync failure must create a visible pending/query/verification state; it must never silently promote compliance or authorisation.

## Definition of Stage 1–3 done

Stage 1–3 is done only when:

- the repository alone can rebuild the Dustin & Diesel custom database state from scratch in an isolated environment;
- deterministic seed data recreates the expected synthetic baseline;
- all database acceptance checks pass;
- security advisor results are acceptable;
- all six roles remain correctly constrained;
- site/organisation separation is intact;
- forbidden transitions are rejected at the database layer;
- professional human outcomes remain restricted to authorised human roles;
- audit events remain attributable;
- no real data or unrelated project resource has been used.
