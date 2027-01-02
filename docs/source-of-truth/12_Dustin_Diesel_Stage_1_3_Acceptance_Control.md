# Dustin & Diesel Stage 1–3 Acceptance Control

Status: repository implementation control created 8 September 2026.

Authority: derived from sources 00–08, `AGENTS.md`, `supabase/seed/seed_expectations.json`, the reconstructed migrations and `supabase/tests/database/stage_1_3_acceptance.test.sql`.

## Acceptance principle

No Stage 1–3 PASS may rely only on the fact that the existing live demo happens to work. The repository must be able to reconstruct and verify the foundation in an isolated empty Dustin & Diesel environment.

## Stage 1 — Database foundation

PASS requires all of the following:

- migrations apply from an empty isolated database without manual schema repair;
- required organisation/site, user, people, requirement, work, Ready Check, pathway, outcome, signature/evidence, permit, recurring task, source/freshness and audit structures exist;
- RLS and site/organisation controls are present on the application data model as intended;
- controlled workflow transition services exist;
- database-level guards reject the prohibited workflow shortcuts;
- Ready depends on a valid current Ready Check;
- Ready to File depends on configured close-out completeness;
- reset/seed technical operations remain restricted;
- security review has no unresolved release-blocking warning;
- the reconstructed schema can be compared to the controlled expected baseline without using real data.

If any migration needs a manual patch that is not committed, Stage 1 fails.

## Stage 2 — Synthetic population

PASS requires:

- `public.dd_reset_demo()` or the repository-approved equivalent recreates the deterministic synthetic baseline;
- people count = 50;
- work item count = 54;
- ready check count = 50;
- app user count = 6;
- workflow and requirement counts match `supabase/seed/seed_expectations.json`;
- candidate IDs follow the synthetic pattern;
- no real/non-demo people exist in the demo organisation;
- S01–S22 scenario coverage from source 11 is present;
- a repeat reset returns the same fixture identifiers and expected counts.

If the seed requires production/customer data, Stage 2 fails.

## Stage 3 — Roles and security

PASS requires the six approved roles:

1. Trainer Assessor
2. Training Administrator
3. Manager / Approver
4. Supervisor / Manager Viewer
5. Read Only / Auditor
6. Demo Administrator

PASS also requires:

- all demo application users are site-scoped;
- Training Administrator cannot record professional assessor outcomes;
- Manager / Approver has only configured approval capability rather than unrestricted operational editing;
- Read Only / Auditor cannot mutate ordinary operational work;
- Demo Administrator retains only the technical/demo capabilities intended by the controlled build;
- ordinary users cannot invoke the privileged deterministic reset;
- public anonymous access does not expose privileged Dustin & Diesel server-side operations;
- material transitions create attributable audit events;
- source/freshness failures remain visible and fail closed.

## Mandatory transition assertions

These transitions must be rejected:

- Planned -> Ready
- Blocked -> Ready
- Blocked -> In Progress
- Delivered -> Closed

A blocked item must return through Ready Check Required and a new valid Ready Check before it can progress.

## Existing automated test

`supabase/tests/database/stage_1_3_acceptance.test.sql` currently provides the executable Stage 1–3 database gate. At the time this control was created it plans 27 assertions covering core table/function presence, deterministic baseline counts, role representation, synthetic IDs, site scope, scenario presence, protected reset/function access, prohibited transitions and assessor-outcome role separation.

Do not reduce this test count or remove an assertion merely to make a rebuild pass. If an assertion is obsolete because the approved source model changed, document the source change and replace it with an equivalent or stronger test.

## Isolated rebuild record

For every final Stage 1 acceptance run, record:

- date/time and timezone;
- repository branch and commit SHA;
- migration head/version;
- verification environment identifier;
- confirmation that the environment is isolated and synthetic-only;
- migration result;
- seed result;
- automated test result;
- actual deterministic counts;
- security advisor result;
- any performance notices that affect correctness/security;
- discrepancies against the controlled baseline;
- final PASS/FAIL judgement and reason.

Do not put passwords, service-role secrets, database credentials or private tokens in the acceptance record.

## Failure handling

If the clean rebuild fails:

1. keep Stage 1 CONDITIONAL/FAIL;
2. identify the first failing migration or assertion;
3. fix the repository migration/test source on an isolated branch;
4. rebuild again from empty;
5. rerun seed, acceptance and security checks;
6. only merge after the full gate passes.

Do not repair the verification environment manually and call that a pass.

## Gate to Stage 4+

New UI/application feature implementation may begin only after the owner explicitly authorises it following a recorded Stage 1–3 PASS.

When authorised, continue the stripped-down first-release workflow in source 07. Historical Stage 4–10 migration names already present in the repository do not override this gate.
