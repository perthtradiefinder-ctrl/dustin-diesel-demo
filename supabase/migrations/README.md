# Dustin & Diesel Supabase migration status

## Controlled resources

- GitHub: `perthtradiefinder-ctrl/dustin-diesel-demo`
- Supabase organisation: `Dustin & Diesel`
- Supabase project: `Dustin-Diesel-Demo`
- Project ref: `qalqydxztrmujbzixulr`
- Region: `ap-southeast-2`

This repository must never operate on `trade-quote-bot`, `trainer-paperwork-tools`, or any unrelated resource.

## Reconstructed migration baseline

The live Dustin & Diesel database existed before this dedicated repository, so the original historical SQL files were unavailable here. The repository now contains a **reconstructed current-schema baseline** derived directly from the controlled live Supabase catalog and function definitions.

The known remote migration versions are preserved as filenames. Versions needed to reconstruct the current state contain consolidated current DDL/function/policy/seed definitions. Historical versions whose final effects are already consolidated are explicit documented no-op placeholders.

This is intentionally a **current-state reconstruction**, not a claim that the exact historical SQL text has been recovered.

The reconstruction now covers:

- 10 Dustin & Diesel enum types;
- all 34 public application tables;
- primary, unique, check and foreign-key constraints;
- current non-constraint indexes;
- RLS enabled on all 34 application tables;
- all 86 current RLS policies;
- private/public identity and authorization helpers;
- workflow/readiness/human-outcome guards;
- operational service functions;
- deterministic base reset and Stage 4–10 synthetic seed extensions already present in the live database;
- 17 `security_invoker` views;
- current application triggers;
- controlled grants and security-definer execution hardening;
- deterministic synthetic seed entrypoint `supabase/seed.sql`.

## Verification status

The source-control gap has been substantially closed, but **Stage 1 is not yet final PASS** until this reconstructed migration set is applied from scratch to an isolated empty Supabase database and compared against the controlled live baseline.

Docker is not required for that proof. The approved verification route is a temporary isolated Supabase project under the `Dustin & Diesel` organisation, followed by schema/count/security/transition acceptance tests. The live `Dustin-Diesel-Demo` project will not be reset or rebuilt for this verification.

## Current live safety position

The controlled live database currently enforces:

- Ready and Blocked are alternative Ready Check outcomes;
- `Planned -> Ready` is rejected;
- `Blocked -> Ready` is rejected;
- `Blocked -> In Progress` is rejected;
- a blocked item must return through `Ready Check Required` and a fresh valid Ready Check;
- `Delivered -> Closed` is rejected;
- stale/incomplete/unverifiable required readiness information fails closed;
- professional human outcomes remain separate from administrative status;
- Training Administrator cannot enter assessor competency outcomes;
- Manager / Approver is not an ordinary operational editor;
- Read Only / Auditor cannot write operational records;
- Demo Administrator owns technical/demo configuration;
- reset/seed technical functions are privileged;
- all six approved demo roles persist through deterministic reset.

The live Supabase security advisor currently reports zero security lints. Performance advisor notices are information-level and are outside this Stage 1–3 reconstruction unless they become acceptance blockers.
