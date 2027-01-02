# Dustin & Diesel State and Authority Control

Status: repository implementation control created 8 September 2026.

Authority: derived from the authoritative source pack and current database guards. This file resolves implementation ambiguity; it is not a client procedure.

## Administrative workflow states

The controlled main sequence is:

`Planned -> Ready Check Required -> Ready -> In Progress -> Delivered -> Paperwork Check Required -> Ready to File -> Filed or Sent -> Closed`

Ready Check has two alternative results:

- `Ready`
- `Blocked`

A blocked item must not proceed directly to Ready or In Progress. After the blocking requirement is resolved, the item returns to:

`Blocked -> Ready Check Required -> fresh Ready Check -> Ready -> In Progress`

`Query`, `Pending` or `Verification Required` may be used for data-quality or exception handling where configured. They must not be interpreted as Ready.

## Forbidden shortcuts

The database and application must reject at least:

- `Planned -> Ready`
- `Blocked -> Ready`
- `Blocked -> In Progress`
- `Delivered -> Closed`

The application must not infer a skipped state merely because a later date, attachment or imported record exists.

## Meaning of key states

### Planned

The work item is identified and planned. Readiness has not yet been established.

### Ready Check Required

The relevant prerequisites must be checked before the activity may progress.

### Ready

A current Ready Check has passed its configured administrative prerequisites. This state does not itself declare competence, safe operation or site authorisation.

### Blocked

At least one required prerequisite is unresolved, unavailable, expired, stale or otherwise fails the configured readiness control. The block reason and next action must be visible.

### In Progress

The authorised activity has begun after required readiness gating.

### Delivered

The training/assessment activity has been delivered. Delivery alone does not mean paperwork is complete, evidence is filed, competence is awarded or final system records are updated.

### Paperwork Check Required

Required fields, dates, evidence, signatures, comments and controlled-form requirements still need administrative review.

### Ready to File

Configured close-out requirements are complete and the record is ready for the approved filing/submission destination.

### Filed or Sent

The evidence has been routed to the approved destination and the routing event/reference has been recorded. Final verification may still be required by the client process.

### Closed

All configured administrative close-out controls have been completed. Closed is an operational workflow state, not an automatic competency or site-access decision.

### Query / Pending / Verification Required

The system lacks reliable information or requires human investigation. These states fail closed for any control that requires confirmed readiness or authority.

## Decision authority separation

The system must keep these concepts distinct:

1. **Administrative workflow status** — may be system-enforced from controlled events.
2. **Evidence completeness** — may be calculated from configured required items.
3. **Trainer/assessor professional judgement** — entered by an authorised human.
4. **Manager approval/authorisation** — entered by an authorised human where the client process requires it.
5. **Final authoritative source-system record** — remains owned by the configured client/RTO system unless explicitly commissioned otherwise.

No later administrative state may fabricate an earlier human decision.

## Role boundary

### Trainer Assessor

May perform operational trainer/assessor actions within assigned scope, including human outcome entry where authorised by the configured demo permissions.

### Training Administrator

May coordinate administrative workflow, close-out and routing within scope. Must not enter professional assessor competency outcomes.

### Manager / Approver

May perform configured approval actions. Is not automatically an ordinary operational work editor or assessor.

### Supervisor / Manager Viewer

May view permitted site-scoped information and configured management views. Write privileges must remain limited to specifically authorised actions.

### Read Only / Auditor

Read-only access to permitted site-scoped records. No ordinary operational mutation.

### Demo Administrator

Technical/demo configuration and controlled test authority. This role does not change the product principle that real-world competency and authorisation remain human/client-controlled.

## Candidate Ready Check rules

A relevant Ready Check can include:

- online/LMS completion
- company induction
- site/client induction
- SOP/procedure requirements
- prerequisite training or competency
- prerequisite VOC where required
- licence/ticket evidence
- required approval
- configured support/LLN record where applicable
- source/freshness verification

If a required item is missing, stale, failed, expired, unsynchronised or unverifiable, it cannot be silently treated as passed.

Ready requires a valid current Ready Check for the work item under the configured rules.

## Human outcome rules

The system may store a human-entered outcome but must not:

- calculate or infer Competent/Not Yet Competent from administrative completion;
- auto-approve a VOC;
- auto-award an NRT outcome;
- convert permit progress into a VOC;
- invent a permit-hours threshold;
- invent an operator-proficiency pass/development threshold;
- sign for a candidate, assessor, SME, supervisor or manager;
- grant plant operation, site access or work authorisation.

## Audit expectation

Material workflow changes should retain, where applicable:

- actor
- timestamp
- previous state
- new state
- reason
- source system/source record
- evidence reference
- approval state

A privileged technical action must be distinguishable from an ordinary user action.
