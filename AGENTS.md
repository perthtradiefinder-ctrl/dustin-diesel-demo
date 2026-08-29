# **Dustin & Diesel — Codex Build Instructions**

## **Project identity**

This repository is exclusively for the Dustin & Diesel training-operations product.

Brand: Dustin & Diesel  
Demo site: Perth Training  
Primary demo trainer: Mak  
Demo data: synthetic operational data only

## **Absolute project boundary**

Never access, modify, inspect, migrate, deploy, configure, copy from, or write to:

* `trade-quote-bot`
* any unrelated GitHub repository
* any unrelated Supabase project or database
* any unrelated Netlify site
* any unrelated deployment
* any unrelated account configuration
* any unrelated environment variable or secret

If a target resource is not positively identified as Dustin & Diesel, do not modify it.

Do not reuse credentials, schemas, migrations, data, code, environment variables or deployment configuration from another project unless explicitly approved by the owner.

## **Required sources before build changes**

Before making build changes, read:

1. `docs/source-of-truth/START_HERE_NEW_PROJECT.md`
2. the current Dustin & Diesel Build Control in `docs/source-of-truth/`
3. authoritative source files `00` through `12` in `docs/source-of-truth/`

Follow the source hierarchy defined in `00_Dustin_Diesel_Knowledge_Base_Index.md`.

Sources `01–08` are higher-authority product/workflow/governance sources.

Sources `09–12` are derived implementation controls and may clarify implementation but may not override `01–08`.

If a future approved client-controlled procedure, legislation, RTO requirement, controlled form or authoritative system conflicts with these implementation documents, the approved client source wins.

## **Current approved scope**

Only Stages 1–3 are currently authorised:

### **Stage 1 — Database foundation**

Build a vendor-neutral relational database foundation with version-controlled migrations.

Support at minimum:

* organisations
* sites
* user profiles
* people
* requirements
* training records
* work items
* Ready Checks
* Ready Check items
* pathway records
* human outcomes
* signatures and approvals
* evidence
* training permits
* permit hours
* recurring tasks
* alerts
* source/sync metadata
* audit events

The schema must support future organisation and site separation even though the first demo uses Perth Training.

Do not create schema solely through manual dashboard changes. Database structure must be reproducible through migrations.

### **Stage 2 — Synthetic population**

Create deterministic synthetic seed and reset tooling.

The seed must cover every scenario defined in `11_Dustin_Diesel_Demo_Seed_and_Test_Spec.md`, including S01–S22.

Create a machine-readable expectations baseline such as:

`seed_expectations.json`

Reset must reproduce the same IDs, workflow states, scenario coverage and expected counts.

Never load or create records derived from real Ozland employees or any other real candidate/employee records.

Do not create real USIs, licence numbers, employee IDs, signatures or government identifiers.

### **Stage 3 — Roles and security baseline**

Implement authentication/RBAC/RLS appropriate to the controlled demo.

Required demo roles:

* Trainer Assessor
* Training Administrator
* Manager / Approver
* Supervisor / Manager Viewer
* Read Only / Auditor
* Demo Administrator

Apply least privilege.

Reset, role configuration, security configuration and integration configuration are privileged technical/demo actions and must not be available to ordinary operational roles.

## **Corrected workflow state model**

Ready and Blocked are alternative outcomes of Candidate Ready Check.

They are NOT consecutive workflow states.

Main path:

Planned  
→ Ready Check Required  
→ Ready  
→ In Progress  
→ Delivered  
→ Paperwork Check Required  
→ Ready to File  
→ Filed or Sent  
→ Closed

Blocked branch:

Ready Check Required  
→ Blocked

Forbidden:

Blocked → In Progress

After resolving a block:

Blocked  
→ Ready Check Required  
→ new valid Ready result  
→ In Progress

Also forbidden:

Delivered → Closed

Delivery alone is not closure.

Every major transition must be explicit and auditable.

Dates or populated fields must not silently imply that an earlier control passed.

`Query`, `Pending` and `Verification Required` are exception/data-trust states used for stale, unavailable, incomplete, disputed or unsynchronised information.

Missing required information must fail closed.

## **Human-decision safeguards**

Dustin & Diesel is a coordination and operating layer.

The application must never autonomously:

* declare competency
* approve a VOC
* award a qualification
* determine assessment pass/fail
* authorise plant operation
* grant site access
* sign for another person
* replace assessor professional judgement
* bypass a prerequisite
* create an employment or disciplinary decision

Keep separate records for:

* system-calculated administrative status
* evidence completeness
* trainer/assessor judgement
* manager approval
* final source-system record

Human outcomes and approvals must be explicitly entered by authorised users.

Administrative permissions must never implicitly grant competency authority.

## **Integration boundary**

Use a vendor-neutral internal data model.

Do not connect live client systems during Stages 1–3.

Do not implement vendor write-back.

No live client API credentials are permitted in the public demo.

Preserve the ability to record:

* source system
* source record ID
* source timestamp
* imported time
* last sync time
* sync state
* sync error

If freshness or required source data cannot be trusted, fail closed.

## **Security rules**

Never commit passwords, API keys, service-role keys or tokens.

Never display secrets in logs, test output, committed fixtures or documentation.

Use environment variables or approved provider secret stores.

RLS must support:

* organisation separation
* site separation
* role-based access
* read/write separation
* least privilege
* privileged reset/configuration isolation

Audit important state changes and privileged actions.

## **Cost-control rules**

Default to free-tier/minimum-credit solutions.

Do not:

* enable paid infrastructure
* create paid branches
* purchase API usage
* invoke unnecessary AI inference
* create unnecessary serverless functions
* trigger production deployments

without explicit owner approval.

If an operation reports a monetary charge or credit cost that has not already been approved, stop before executing it and report the cost.

## **Deployment rule**

Stages 1–3 require no production Netlify deployment.

Do not modify the existing prototype deployment during these stages.

Do not commence Stage 4 UI work until Stages 1–3 pass acceptance testing and the owner explicitly approves continuing.

## **Required engineering record**

Maintain `docs/BUILD_JOURNAL.md`.

After each controlled stage group record:

* stages worked
* files changed
* migrations applied
* tests passed
* tests failed
* remaining defects
* costs/credits changed
* relevant project/deployment identifiers
* exact next action

## **Definition of done for Stages 1–3**

Do not claim completion until:

* migrations rebuild the schema deterministically
* all synthetic S01–S22 scenarios exist
* reset returns the exact deterministic baseline
* no real operational identities exist
* Blocked → In Progress fails
* Delivered → Closed bypass fails
* Ready requires a valid Ready Check
* human outcome authority remains separate from administrative permission
* unauthorised role actions fail
* ordinary users cannot reset or modify security configuration
* major workflow changes produce audit records
* stale/missing required data fails closed
* security/RLS review passes without unresolved critical defects

Stop after Stage 3 and present the owner with the test results.

Do not begin Stage 4 without explicit approval.
