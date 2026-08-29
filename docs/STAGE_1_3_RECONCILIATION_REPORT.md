# Stage 1–3 Reconciliation Report

## Status

**Stage 1: CONDITIONAL — database behaviour is reconciled, but the historical live migration baseline is not yet source-controlled in this dedicated repository.**

**Stage 2: PASS for deterministic synthetic baseline verification.**

**Stage 3: PASS for the reconciled demo role/security baseline tested in the live Dustin & Diesel Supabase project.**

Do not begin Stage 4 from this report alone. Stage 1 still requires source-controlled baseline capture and clean rebuild proof.

## Stage 1 — Database foundation

Verified in the controlled Supabase project:

- coherent relational training-operations model exists;
- organisation/site concepts exist;
- application users are now site-scoped;
- Ready Check and human outcome records are separate;
- source/freshness metadata is represented;
- audit structure exists;
- reset functions exist and are privileged;
- direct workflow state changes are now protected by database-level guards;
- `Planned -> Ready` is rejected;
- `Blocked -> Ready` is rejected;
- `Blocked -> In Progress` is rejected;
- `Delivered -> Closed` is rejected;
- Ready requires a valid current Ready Check;
- Ready-to-File requires configured close-out/signature/evidence completeness.

Outstanding Stage 1 control:

The dedicated GitHub repository does not yet contain the historical migration SQL that built the pre-existing live database. A controlled baseline pull and clean rebuild test are still required.

## Stage 2 — Synthetic population

Final reset baseline verified:

- 50 synthetic people;
- 54 work items;
- deterministic fixture IDs unchanged through reset;
- synthetic candidate IDs use `DD-DEMO-*`;
- no non-demo people exist in the public demo organisation;
- Ready, Blocked, In Progress, Delivered, Paperwork Check Required, Ready to File, Filed/Sent, Closed and Query states are populated;
- approaching expiry, expired and required-not-completed examples exist;
- stale/query source states exist;
- permits, external requests, recurring tasks, evidence/signature gaps and handover items are populated;
- exact expected counts are recorded in `supabase/seed/seed_expectations.json`.

## Stage 3 — Roles / security

Six demo roles now exist and persist through reset:

1. Trainer Assessor
2. Training Administrator
3. Manager / Approver
4. Supervisor / Manager Viewer
5. Read Only / Auditor
6. Demo Administrator

Verified controls:

- Training Administrator cannot enter professional assessor outcomes;
- Manager / Approver is not an ordinary operational work editor;
- Manager / Approver can perform configured approval fields;
- Read Only / Auditor can read permitted own-site data but cannot update work;
- Demo Administrator can access technical/demo configuration;
- reset functions remain service-role only;
- actor identity helper was hardened so authenticated users cannot override actor identity through the internal transition setting;
- successful workflow transition audit recorded actor, previous state, new state and timestamp;
- Supabase security advisor reports **0 security lints** after hardening.

## Performance notes

Supabase performance advisor still reports information-level notices for several pre-existing later-stage foreign-key indexes and unused indexes. These are not Stage 1–3 security blockers and were deliberately not expanded into Stage 4+ work during this reconciliation.

## Deployment / integration

No Netlify deployment was performed.

No live client/vendor integration was enabled.

No OpenAI API runtime was added.

The Supabase dashboard screenshot previously showed a GitHub link to an older repository. The controlled code repository for future Dustin & Diesel work is `perthtradiefinder-ctrl/dustin-diesel-demo`; the Supabase GitHub integration should be manually repointed to that repository before deployment automation is used.

## Required owner confirmation

The next controlled action is to capture the full live Supabase baseline into the dedicated `dustin-diesel-demo` repository and prove a rebuild from version-controlled migration files.

Do not use another repository as a migration source.
