# Dustin & Diesel Demo Seed and Test Specification

Status: repository implementation control created 8 September 2026.

Authority: derived from sources 00–08, the current deterministic seed expectations and the Stage 1–3 acceptance test. This is a test specification, not a client procedure.

## Purpose

The synthetic dataset must make every important first-release workflow state demonstrable without using real worker data. Reset must be deterministic enough for automated acceptance tests and repeatable demonstrations.

## Locked deterministic baseline

The repository currently records these expected post-reset counts:

- people: 50
- work items: 54
- ready checks: 50
- application users: 6
- Ready work items: 5
- Blocked work items: 6
- In Progress work items: 5
- Paperwork Check Required: 5
- Ready to File: 5
- open permits: 6
- open external requests: 6
- recurring tasks due/not complete: 3
- handover items: 50
- missing required signatures: 20

Expected workflow distribution:

| Status | Count |
|---|---:|
| Planned | 4 |
| Ready Check Required | 7 |
| Ready | 5 |
| Blocked | 6 |
| In Progress | 5 |
| Delivered | 5 |
| Paperwork Check Required | 5 |
| Ready to File | 5 |
| Filed or Sent | 4 |
| Closed | 4 |
| Query | 4 |

Expected requirement distribution:

| Requirement status | Count |
|---|---:|
| Current | 215 |
| Expiring | 30 |
| Expired | 32 |
| Required Not Completed | 31 |
| Query | 26 |

The executable source for deterministic expectations remains `supabase/seed/seed_expectations.json`. If this document and that file differ, resolve the discrepancy before acceptance.

## Synthetic identity rules

- Candidate identifiers use `DD-DEMO-###`.
- No real employee IDs, USIs, licence numbers, signatures, phone numbers or confidential source data.
- Demo organisation/site data is fictional.
- Every demo application user is site-scoped.
- Six approved active demo roles are represented.
- Reset remains restricted to technical demo administration.

## Required scenario catalogue S01–S22

The dataset may represent more than one scenario on one synthetic candidate. These IDs describe required coverage, not a requirement to create exactly 22 people.

### S01 — Current requirement
A candidate has a current requirement with trusted source/freshness metadata and no urgent action.

### S02 — Approaching expiry
A requirement is Expiring and appears in operational priority/reporting without being silently treated as expired.

### S03 — Expired requirement
A requirement is Expired and produces the appropriate visible action/exception state.

### S04 — Required not completed
A required training/competency item has not been completed and remains visible in GAP/priority views.

### S05 — Planned work
A work item is Planned and cannot skip directly to Ready.

### S06 — Ready Check required
A work item requires a Candidate Ready Check before progression.

### S07 — Ready result
A work item has a valid current Ready Check and is Ready for the next controlled step. Ready does not itself mean competent or authorised.

### S08 — Blocked prerequisite
A Ready Check produces Blocked with a specific reason and next action. A blocked item cannot progress directly to Ready or In Progress.

### S09 — Ready Check re-run after block resolution
A blocked item can return to Ready Check Required and must receive a fresh valid Ready result before progressing.

### S10 — Assessment/pathway in progress
A synthetic pathway is In Progress only after readiness gating and retains one clear next action.

### S11 — Human outcome required
A pathway requiring professional judgement exists and demonstrates the separation between administrative processing and authorised assessor judgement.

### S12 — Missing signature
A delivered/in-progress pathway has a required signature missing and stays visibly incomplete.

### S13 — Delivered but paperwork not checked
A Delivered item demonstrates that delivery cannot jump directly to Closed.

### S14 — Paperwork check required
An item is in Paperwork Check Required with fields/evidence/signature completeness visible.

### S15 — Ready to file
An item reaches Ready to File only after configured close-out controls and required evidence/signatures are complete.

### S16 — Filed or sent
An item has a recorded approved destination and filing/submission reference/date. It remains distinct from Delivered and Paperwork Checked.

### S17 — Closed work
A fully closed administrative workflow item exists for completed-work views. Closed is not an automatically generated competency decision.

### S18 — Open Training Permit with hours
An open synthetic permit contains candidate/task, issue/approval state, authorised trainer/operator, hours logged, progression state, management sign-off state and next action. No universal hours threshold is invented.

### S19 — External Training Request
An external request remains open with approval/booking/evidence state and an explicit next action.

### S20 — Recurring compliance task due
At least one configured recurring task is incomplete/due so dashboard and handover views demonstrate period controls without hard-coding a real company's policy.

### S21 — Handover item
Open operational work produces a handover item with owner, due date and next action rather than relying on trainer memory.

### S22 — Data trust / Query / stale source
A record with stale, missing, failed or unverifiable source information is represented with a visible fail-closed data-trust state and cannot silently produce Ready, competent or authorised status.

## Role and access acceptance coverage

The acceptance suite must also prove:

- all six active demo roles exist;
- every demo app user is site-scoped;
- Training Administrator cannot enter professional assessor outcomes;
- Manager / Approver is not an unrestricted operational editor;
- Read Only / Auditor cannot change ordinary operational records;
- demo reset remains restricted to the approved technical role/service;
- protected server-side functions are not exposed to public anonymous use;
- successful material workflow actions record the authenticated actor in the audit trail.

## Transition coverage

Automated tests must prove the known forbidden transitions fail:

- Planned -> Ready
- Blocked -> Ready
- Blocked -> In Progress
- Delivered -> Closed

The suite should also prove at least one valid controlled progression produces an audit event recording actor, previous state, new state and timestamp.

## Reset acceptance

After each deterministic reset:

1. expected fixed identifiers used by fixtures remain stable;
2. counts match `seed_expectations.json`;
3. no non-demo person is present in the demo organisation;
4. candidate-code pattern is valid;
5. scenario coverage S01–S22 is present;
6. six roles persist;
7. reset access remains restricted;
8. test mutations can be discarded by a final reset.

## Presentation coverage

Once UI work is authorised, S01–S22 must support a five-minute demo showing priority work, Ready vs Blocked, block reasons, pathway progress, missing signatures, permit hours, matrix status, close-out stages, closed work, handover and source freshness.
