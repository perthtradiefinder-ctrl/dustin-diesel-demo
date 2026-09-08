# Dustin & Diesel Dashboard Functional Specification

## Objective

Build a stripped-down, mobile-first training-operations dashboard that demonstrates the highest-value parts of the source workflow without rebuilding every system used by a mining company.

The first demonstration uses:

- Dustin & Diesel branding
- trainer Mak
- site Perth Training
- synthetic candidate and training data only

## Navigation

Keep the primary navigation small.

Recommended first-release sections:

1. Dashboard
2. People
3. Work Queue
4. Matrix
5. Close-Out and Handover

Assessment and pathway detail should open from the People or Work Queue views rather than becoming a large collection of separate top-level pages.

## Dashboard

The dashboard should answer what needs attention now.

Display operational counts for:

- candidates on the current plan
- Ready
- Blocked
- training approaching expiry
- expired requirements
- required not completed
- assessments in progress
- missing signatures
- paperwork check required
- evidence ready to file
- open permits
- external training requests
- recurring period tasks
- handover items

Include a short priority queue showing the highest-risk or nearest-due actions.

## People

Provide searchable synthetic candidate profiles.

Each profile should contain the fields required for the demo, such as:

- candidate name
- candidate ID
- site
- department
- role
- supervisor or manager role
- current requirements
- completed training
- licences or tickets
- competency records
- VOC status
- online or LMS requirements
- expiry dates
- planned work
- open assessments
- evidence status
- open actions
- notes appropriate to the training workflow

Do not include real personal identifiers.

## Work Queue

This is the core operating screen.

Each work item should support:

- candidate
- requirement
- department and role
- current status
- expiry or due date
- on-site or available flag
- pathway type
- blocking prerequisite flag
- priority
- planned date
- Ready Check date and result
- delivered date
- paperwork checked date
- filed or sent date
- destination or target system
- one clear outstanding action
- owner
- notes
- source system

Suggested pathways:

- NRT
- VOC
- SME-supported VOC
- Training Permit
- Operator Proficiency
- Field Interaction
- External Training Request

Optional future types can be added through configuration.

## Candidate Ready Check

Opening a planned assessment should expose a Ready Check before the activity can move to In Progress.

Configurable checks may include:

- online learning completed
- company induction completed
- site or client induction completed
- SOP and procedure requirements completed
- prerequisite training held
- prerequisite VOC held
- required licence or ticket held
- required approval present
- support or LLN note recorded where required

Result:

- Ready
- Blocked

If Blocked, the user must see the exact outstanding requirement and next action.

The software may enforce the workflow status but the authorised trainer remains responsible for the real-world decision under client procedure.

## Assessment and pathway tracker

A pathway record should show a concise timeline rather than attempt to reproduce every controlled paper form in the first demo.

Possible sections:

- readiness
- scheduled activity
- theory status where relevant
- practical status where relevant
- evidence captured
- required signatures
- human outcome
- development or remedial action
- paperwork check
- filing or submission

The demo should show missing items and next actions clearly.

## Training Permit and hours

For an open permit display:

- permit ID
- candidate
- equipment or task
- issue date
- approval state
- workplace trainer or authorised operator
- hours logged
- target or approved progression rule if configured
- progression status
- management sign-off
- next action

Do not invent a universal target-hours rule.

## Matrix

Provide a digital matrix generated from the same records used by the dashboard.

Support:

- worker rows
- training or competency requirements
- written status values
- search
- site filtering
- department filtering
- role filtering
- worker filtering
- requirement filtering
- saved views
- print or export

The matrix should not require a user to delete columns and rebuild filters after every source-system export.

## Close-Out

Provide a close-out queue containing records that are delivered but not fully closed.

For each item show:

- candidate
- document or pathway type
- signatures complete or incomplete
- fields checked or not checked
- attachments complete or incomplete
- agreed file name
- destination
- sent or filed date
- query reason

A record is not Closed simply because training was delivered.

## Handover

Generate handover from all open work.

Include:

- open permits
- blocked candidates
- assessments in progress
- missing signatures
- unfiled evidence
- open training requests
- development actions
- recurring tasks not complete
- next action
- owner
- due date

Allow export to a simple report.

## Reports

Keep the initial report set practical:

- Training GAP
- Candidate Ready status
- Training Matrix
- Open Permits and Hours
- Assessment Activity
- Missing Signatures
- Evidence Awaiting Filing
- Closed Work
- End-of-Period Summary
- Handover Summary

Use filters rather than separate bespoke reports wherever possible.

## Alerts

The system can create administrative alerts for:

- approaching expiry
- expired requirement
- missing prerequisite
- missing signature
- evidence awaiting filing
- assessment awaiting processing
- permit needing review
- overdue action
- recurring task due

An alert creates work. It does not automatically change competency, work authorisation or site access.

## Audit trail

Important actions should record:

- who performed the action
- what changed
- previous state
- new state
- date and time
- evidence reference
- approval state
- source system or import source

## Responsive design

The demonstration should work on desktop, tablet and phone.

On phone:

- use large tap targets
- keep the current action obvious
- avoid dense grids for primary workflows
- make work items and Ready Checks card-based
- allow the matrix to use horizontal scrolling or a worker-detail alternative
- keep upload or evidence actions reachable without deep navigation

## First-release acceptance criteria

The demo is successful when a user can:

- open the dashboard and identify priority work
- find a synthetic candidate
- see that candidate's requirements and current state
- run a Candidate Ready Check
- see a Blocked reason
- progress a Ready candidate into an assessment workflow
- update signature and evidence status
- see Delivered, Checked and Filed as separate states
- view an open permit and hours
- view the matrix
- close out a record
- generate a handover report
- switch between synthetic workflow examples without using any real company data
