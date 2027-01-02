# Dustin & Diesel Product Brief

## Product definition

Dustin & Diesel is a configurable training-operations dashboard for mining, civil, resources and high-risk work environments.

It is intended to sit above or alongside a client's existing training and compliance software and give trainers, assessors and training administrators one operational view of the work they must complete.

The first demonstration is branded Dustin & Diesel, uses trainer Mak, and uses the fictional site Perth Training.

## Problem being solved

The source workflow shows a capable trainer working across multiple systems and paper steps. The administration problem is not usually that the trainer does not know what to do. The problem is that the work is fragmented across training systems, learning systems, spreadsheets, rosters, paper forms, email, document folders and handovers.

The recurring friction includes:

- exporting a GAP report and reformatting it repeatedly
- exporting and manually formatting a training matrix
- checking the same person's profile several times
- discovering prerequisites too late
- managing paper assessments and multiple signatures
- scanning, reviewing, renaming and filing documents
- navigating deep document folders
- forwarding or resending completed evidence
- keeping long-running permits visible across handovers
- remembering recurring compliance tasks
- identifying which assessment is delivered but not checked
- identifying which paperwork is checked but not filed
- rebuilding end-of-period handover information from memory
- re-entering information downstream

Dustin & Diesel should reduce those handoffs without weakening the controlled process.

## Primary users

The first product is designed around:

- Trainer Assessor
- Training Administrator
- Training and Development Manager
- Supervisor or Manager
- authorised approvers

Future configurations may add RTO administration, contractor onboarding or management reporting roles.

## Demonstration scenario

The demo site is Perth Training.

The trainer is Mak.

The seeded candidate set must be synthetic and should cover enough different states to demonstrate the system, including:

- current training
- training approaching expiry
- expired training
- required training not completed
- candidate ready for assessment
- candidate blocked by prerequisite
- VOC planned
- VOC underway
- assessment awaiting a signature
- assessment delivered but paperwork not checked
- paperwork checked but not filed
- evidence submitted
- open training permit with logged hours
- external training request awaiting approval
- completed work
- handover item outstanding

The demo should use fictional departments, roles, employee IDs, licence details, signatures and evidence references.

## Product outcome

A user opening Dustin & Diesel should be able to answer quickly:

- What must I do today?
- Who is actually available?
- Who is ready?
- Who is blocked, and why?
- What assessments are in progress?
- What signatures are missing?
- What paperwork still needs checking?
- What evidence still needs filing or sending?
- What permits are still open?
- Are the recurring training tasks complete?
- What needs to be handed over?

## Core status model

Use clear written states.

Suggested operational sequence:

- Planned
- Ready Check Required
- Blocked
- Ready
- In Progress
- Delivered
- Paperwork Check Required
- Ready to File
- Filed or Sent
- Verified or Closed
- Query

Do not collapse Delivered, Paperwork Checked and Filed or Sent into one status. Those are separate control points.

## Candidate readiness

Before a relevant assessment begins, the dashboard should display a Candidate Ready Check.

The generic readiness check can include:

- required online or LMS training complete
- company induction complete
- site or client induction complete
- required SOPs and procedures identified and understood
- required licence or NRT evidence present
- prerequisite competency present
- existing VOC present when the pathway requires it
- support or LLN requirements recorded where applicable
- required approval present

A failed prerequisite produces a blocked state and a reason. It does not invent a workaround.

## Primary pathways

### Training GAP and planning

Retrieve or import outstanding requirements, filter to available candidates, prioritise risk and expiry, and build the period plan.

### NRT tracking

Track the request, enrolment and attendance paperwork, theory, practical, paperwork check, evidence submission and processing state. The RTO's approved instruments and decisions remain authoritative.

### VOC

Track readiness, correct form, machine or task details, theory, practical, required evidence, signatures, outcome, paperwork check and final evidence routing.

### SME-supported assessment

Track the competent SME, required approval, SME evidence attachment and all normal assessment controls.

### Training Permit

Track permit approval, applicant acknowledgement, supervised development, hours, workplace trainer or authorised operator, progression status, manager sign-off and readiness for the next formal training pathway.

A trainer decision that a person can progress in supervised operations must not automatically be labelled a VOC.

### Operator Proficiency

Track the prerequisite VOC, assessment fields, required comments, development actions and all required human signatures.

### Field Interaction

Track completion, evidence or photos where approved, participant signature and submission status.

### External Training Request

Track request preparation, required approval chain, booking or provider status, evidence received and processing state.

### Document Close-Out

Use one common close-out process across document types:

- verify fields
- verify dates and times
- verify required signatures
- verify attachments
- verify comments or evidence
- generate the agreed file name
- identify the correct destination
- send or file
- record the date and evidence reference

### Handover

Generate handover from open work rather than from memory. Include open permits, missing signatures, incomplete assessments, unfiled documents, outstanding training requests, recurring tasks and next actions.

## What not to build into the first version

Do not turn the first Dustin & Diesel demo into:

- a payroll system
- a recruitment platform
- a full HRIS
- a mine-production system
- a learning-content authoring suite
- an autonomous assessment engine
- an autonomous site-access system
- a replacement RTO student management system
- a replacement document-management platform

## Product positioning

Dustin & Diesel should be presented as the layer that makes training operations easier to see and execute.

It should not be sold as a replacement for a company's trusted compliance system unless a future client explicitly commissions that work.
