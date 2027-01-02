# Dustin & Diesel Project Build Instructions

## Mission

Build a stripped-down, presentation-ready Dustin & Diesel training-operations dashboard using the source pack in this project.

The product must demonstrate how a trainer or training team can control the end-to-end administrative workflow while leaving competency decisions and official records with authorised people and client systems.

## Locked demo configuration

- Brand: Dustin & Diesel
- Trainer: Mak
- Site: Perth Training
- Data: synthetic only
- No real candidate or worker records
- No real API credentials in the public demo
- Real software names may be used only as integration examples

## Source hierarchy

Treat `02_Ozland_Workflow_Reference_Sanitised.md` as the operational workflow origin.

Treat `01_Dustin_Diesel_Product_Brief.md` and `03_Dustin_Diesel_Dashboard_Functional_Spec.md` as the product requirements.

Treat the Integration, Security and ROI files as constraints.

Do not import old brainstorming features just because they appear in an archived source. A feature belongs in the first build only if it supports the current stripped-down workflow.

## Build rule

For every feature ask:

- Does this help the trainer see work?
- Does this help prioritise work?
- Does this help prevent a prerequisite miss?
- Does this help complete or track an assessment pathway?
- Does this help close out evidence?
- Does this help hand over or report work?

If the answer is no to all of those, leave it out of the first build.

## First-release scope

Build:

- Dashboard
- People
- Work Queue
- Candidate Ready Check
- assessment and pathway tracker
- Training Permit and hours tracker
- Matrix
- Close-Out queue
- Handover generator
- core reports
- synthetic demo dataset
- source-system label and import-ready data model
- audit events for major workflow changes

## First-release exclusions

Do not build yet:

- autonomous competency decisions
- autonomous site access
- payroll
- recruitment
- full HRIS
- complete RTO SMS replacement
- learning-content authoring
- mine production systems
- live write access to client systems
- unnecessary management dashboards disconnected from trainer work

## UX rule

The user should not need to learn a complicated enterprise system to understand the demo.

The main screen should immediately show priority work.

Use plain operational language.

Keep the number of top-level navigation items small.

On a candidate or work item, show one clear next action.

## State model

Use separate control points:

- Planned
- Ready Check Required
- Ready
- Blocked
- In Progress
- Delivered
- Paperwork Check Required
- Ready to File
- Filed or Sent
- Closed
- Query

Do not automatically skip stages because a later date happens to exist in seed data.

## Human controls

Require explicit human input for:

- assessment outcome
- competency judgement
- manager approval
- exception acceptance
- authorisation
- final verification where the client process requires it

The demo may simulate these approvals using synthetic users.

## Integration design

The core app must use a vendor-neutral internal data model.

Each integration should be an adapter.

Support a basic Import mode first so the product can demonstrate value without live vendor credentials.

Initial import formats can include:

- CSV
- Excel-derived CSV
- approved export files
- synthetic JSON fixtures for demo development

Later integrations can connect to vendor APIs.

## Data freshness

Every imported or synchronised record should be capable of showing:

- source system
- source record ID
- source timestamp
- last sync time
- sync state

If the data is stale or sync fails, show that state.

## Seed data

Create enough synthetic candidates to demonstrate every important workflow state.

Use varied fictional departments, roles and equipment or task types.

The demo may include common training equipment examples such as loaders, excavators, dozers and telehandlers, but must remain configurable.

Do not create real-looking government identifiers or reuse actual employee identities.

## Demo storyboard

A strong five-minute presentation should be possible:

1. Open Dashboard and show today's priority work.
2. Open a candidate who is Blocked and show exactly why.
3. Open a Ready candidate and move into the planned pathway.
4. Show an assessment with a missing signature.
5. Show an open permit and hours progression.
6. Show the matrix without spreadsheet reformatting.
7. Show a Delivered item still waiting for paperwork check or filing.
8. Close a completed item.
9. Generate the handover from the remaining open work.
10. Open Integrations and explain that the same operating layer can connect to different client systems.

## Quality gates

Before presenting the demo:

- no real employee or candidate data exists
- Mak and Perth Training are displayed consistently
- no Ozland branding appears in the public UI
- Ozland is mentioned only in internal source provenance if needed
- blocked prerequisites cannot silently progress
- competency is never auto-decided
- Delivered, Checked and Filed are separate
- every seeded workflow has a logical next action
- matrix and reports use the same underlying records as the work queue
- handover is generated from open records
- integration labels do not pretend a live connection exists when it is mocked
- phone and desktop layouts are usable

## Development sequence

1. Data model and synthetic seed data.
2. Work Queue and state transitions.
3. Candidate Ready Check.
4. People profile.
5. Dashboard counters and priority list.
6. Pathway trackers and permit hours.
7. Close-Out queue.
8. Matrix.
9. Handover and reports.
10. Integration adapter interface and mocked connectors.
11. Security and audit review.
12. Presentation polish only after the workflow passes end-to-end testing.
