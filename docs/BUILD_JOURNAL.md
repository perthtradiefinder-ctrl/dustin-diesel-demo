# Dustin & Diesel Build Journal

## 2026-08-30 — Stage 1–3 reconciliation checkpoint

### Scope worked

Stages 1–3 only:

1. Database foundation reconciliation
2. Deterministic synthetic population verification
3. Roles / security baseline reconciliation

No UI work, Netlify deployment, vendor integration, or Stage 4+ feature implementation was started.

### Controlled resources

- GitHub: `perthtradiefinder-ctrl/dustin-diesel-demo`
- Supabase: `Dustin-Diesel-Demo`
- Supabase project ref: `qalqydxztrmujbzixulr`
- Region: `ap-southeast-2`

No changes were made to `trade-quote-bot` or any unrelated repository/database/deployment.

### Findings before reconciliation

The Supabase project already contained a substantial synthetic Dustin & Diesel implementation, including migrations labelled through Stages 7–10. It had 50 synthetic people, 54 work items, pathway data, RLS, deterministic reset functions and source/freshness examples.

The Stage 1–3 baseline still had material gaps:

- only four application roles existed instead of the approved six;
- `Blocked -> Ready` was permitted by the transition service;
- `Planned -> Ready` could skip `Ready Check Required`;
- direct table status updates were not protected by a database-level transition guard;
- Training Administrator / Manager permissions were too broad around human outcomes and operational writes;
- the existing actor helper was unusable from authenticated approval triggers and required hardening;
- site scope was not represented on application users;
- the dedicated GitHub repository did not contain the historical live migration source.

### Migrations applied

- `20260829172037_stage_1_3_role_enum_and_site_scope`
- `20260829172127_stage_1_3_role_security_reconciliation`
- `20260829172144_stage_1_3_demo_role_seed_persistence`
- `20260829172225_stage_1_3_state_and_readiness_guards`
- `20260829172328_stage_1_3_reconciliation_acceptance_1`
- `20260829172447_stage_1_3_identity_actor_hardening`
- `20260829172502_stage_1_3_reconciliation_acceptance_2_v3`
- `20260829172524_stage_1_3_reconciliation_reset_verify`
- `20260829172616_stage_1_3_audit_acceptance_and_final_reset`
- `20260829172807_stage_1_3_security_definer_lint_hardening`
- `20260829172822_stage_1_3_post_lint_acceptance`

### Security / role changes

The six approved demo roles now exist and persist through reset:

- Trainer Assessor
- Training Administrator
- Manager / Approver
- Supervisor / Manager Viewer
- Read Only / Auditor
- Demo Administrator

Application users are now site-scoped to Perth Training for the demo baseline.

Training Administrator can no longer enter assessor human outcomes. Manager / Approver is no longer an ordinary operational work editor. Read Only / Auditor can read permitted own-site operational data but cannot update it. Demo Administrator is the technical/demo configuration role.

Reset functions remain executable only by `postgres` / `service_role`.

### Workflow hardening

Database-level guards now enforce the controlled sequence rather than relying only on application code.

Confirmed rejections:

- `Planned -> Ready`
- `Blocked -> Ready`
- `Blocked -> In Progress`
- `Delivered -> Closed`

`Blocked` must return to `Ready Check Required` before a fresh Ready result can be used.

Stale, failed, pending, incomplete or unverifiable required readiness controls fail closed rather than producing Ready.

Ready-to-File now requires the configured close-out checks plus required signature/evidence completeness.

### Acceptance tests passed

- deterministic IDs survive reset;
- reset restores 50 synthetic people, 54 work items and 6 demo app users;
- all demo app users have site scope;
- no non-demo people exist in the public demo baseline;
- candidate identifiers follow the synthetic `DD-DEMO-*` pattern;
- Ready and Blocked examples exist;
- approaching-expiry, expired and required-not-completed examples exist;
- stale/query source examples exist;
- Manager / Approver cannot transition ordinary operational work;
- Training Administrator cannot enter professional human outcomes;
- Read Only / Auditor cannot update work;
- Manager / Approver can perform a configured Ready Check approval field;
- Demo Administrator can access technical/demo configuration;
- a successful controlled state transition produced an actor-attributed audit event;
- the final deterministic reset restored the clean baseline.

### Current deterministic counts

See `supabase/seed/seed_expectations.json`.

Key counts after the final reset:

- people: 50
- work items: 54
- app users: 6
- Ready: 5
- Blocked: 6
- In Progress: 5
- Paperwork Check Required: 5
- Ready to File: 5
- Expiring requirements: 30
- Expired requirements: 32
- Required Not Completed: 31
- Missing required signatures: 20
- Open permits awaiting sign-off: 6
- Open external requests: 6
- Recurring tasks not complete: 3
- Handover items: 50

### Advisor results

Supabase security advisor after hardening: **0 security lints**.

Supabase performance advisor reports information-level notices, mainly missing indexes on some pre-existing later-stage foreign keys and unused indexes. These are not security defects and were not changed because this reconciliation is restricted to Stages 1–3.

### Cost / credits

No paid service was enabled and no purchase was made during this reconciliation.

No Netlify production deployment was triggered.

No OpenAI API runtime credits were purchased or used for the application.

### Remaining blocker before Stage 1 final acceptance

The dedicated GitHub repository was created after the live Supabase database and its historical migrations. The older live SQL migrations are therefore not yet present in this repository.

This prevents a truthful claim that the database can currently be rebuilt from the dedicated GitHub repository alone.

### Exact next action

From the dedicated Dustin & Diesel workspace only, capture the complete live Supabase schema/migration baseline into `dustin-diesel-demo` using a controlled Supabase CLI baseline / `db pull` workflow. Review it against the authoritative sources and prove a clean rebuild.

Do not pull migration source from `trade-quote-bot`, `trainer-paperwork-tools`, or another repository.

Stop at this checkpoint for owner confirmation before performing that baseline capture or moving beyond Stage 3.
