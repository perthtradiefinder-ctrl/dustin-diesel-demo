# Dustin & Diesel Supabase migration status

## Controlled project

Supabase project: `Dustin-Diesel-Demo`

Project ref: `qalqydxztrmujbzixulr`

Region: `ap-southeast-2`

This repository must never be used to operate on `trade-quote-bot` or any unrelated Supabase project.

## Current live reconciliation migrations

The following migrations were applied to the controlled Dustin & Diesel Supabase project during the Stage 1–3 reconciliation on 2026-08-30 (Perth time):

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

## Important baseline gap

The live project already contained older migrations covering Stages 1–10 before the dedicated `dustin-diesel-demo` GitHub repository was created. Those historical SQL migration files are not yet present in this repository.

Therefore, do **not** claim Stage 1 is fully source-controlled or reproducible from GitHub yet.

Before Stage 1 can receive final acceptance, capture the full live schema/migration baseline into this repository using the Supabase CLI from the dedicated Dustin & Diesel workspace (for example a controlled `supabase db pull` / baseline workflow), review the generated SQL, and prove a clean rebuild from version-controlled migrations.

Do not source those missing migrations from `trade-quote-bot`, `trainer-paperwork-tools`, or any unrelated repository.

## Current safety position

The live database has been reconciled so that:

- Ready and Blocked are alternative outcomes of Ready Check.
- `Blocked -> In Progress` is rejected.
- `Blocked -> Ready` is rejected; the item must return to `Ready Check Required`.
- `Delivered -> Closed` is rejected.
- stale/incomplete required readiness data fails closed.
- human outcomes are restricted to authorised Trainer Assessor / Demo Administrator test authority.
- Manager / Approver is not an ordinary operational editor.
- Read Only / Auditor is read-only.
- Demo Administrator owns technical/demo configuration actions.
- reset functions remain service-role only.
- all six approved demo roles persist through deterministic reset.
- Supabase security advisor currently reports no security lints.

Performance advisor information notices remain for some pre-existing later-stage foreign-key indexes. They are not security defects and are not being changed during the Stage 1–3-only reconciliation.
