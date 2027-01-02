# Ozland Workflow Reference — Sanitised for Dustin & Diesel

## Status of this source

This file preserves the operational lessons from the audited Ozland trainer-assessor workflow while removing real worker data and converting person-specific routing into generic role names.

It is a historical workflow reference for product design. It is not an Ozland-controlled procedure, it is not an instruction to another client, and it must not be represented as a current policy for any organisation.

The Dustin & Diesel demo uses Perth Training, trainer Mak and synthetic candidates.

## Source systems observed in the original workflow

The source environment used several tools together:

- Stems One as the central training and personnel record system
- LMS One for online learning
- Comply One for digital forms and field capture
- Egnyte for controlled documents, rosters and evidence folders
- Microsoft 365 for Excel processing and email
- paper assessment forms for several pathways

The key design lesson is that the trainer worked across multiple systems. Dustin & Diesel should coordinate that work rather than automatically replace those systems.

## Canonical task model

### Start-of-period planning

1. Run the Training GAP Report.
2. Keep the required outstanding statuses from the source system.
3. Check the current roster or availability source.
4. Identify candidates who are actually available.
5. Prioritise expired or blocking requirements first, followed by expiring and other required items.
6. Build a realistic training plan.

### Candidate Ready Check

Before a relevant assessment:

1. Open the candidate's training profile.
2. Review required items.
3. Review completed training.
4. Confirm required online learning.
5. Confirm inductions.
6. Confirm relevant SOP and procedure requirements.
7. Confirm prerequisite competency or prior VOC where the pathway requires it.
8. Record support or LLN considerations where applicable.
9. Record Ready or Blocked, the date, and the reason.

A blocking prerequisite means the assessment does not proceed until the requirement is resolved under the controlled process.

## Training and assessment pathways

### Nationally Recognised Training

The source sequence included:

- request from an authorised supervisor or manager
- enrolment paperwork
- USI where required by the RTO process
- attendance record
- theory
- practical
- paperwork check
- submission to the training-processing function

Dustin & Diesel may track these steps but must not replace an RTO's approved assessment instruments, judgement, certification or recordkeeping duties.

### Verification of Competency

The source workflow required a readiness check before the VOC and included controls such as:

- required online learning completed before proceeding
- complete cover information
- machine or task information
- machine hours where required
- theory and practical sections
- required start times
- candidate acknowledgements or signatures at required stages
- Take 5 and prestart evidence where the controlled form requires them
- every required box completed
- final human signatures in the required order
- evidence routed to the authorised upload destination

Dustin & Diesel should track completeness and routing but must not decide competence.

### Subject Matter Expert supported assessment

When the trainer is not qualified for the equipment or task, the source workflow uses an SME process.

The generic control is:

- identify an appropriately competent SME
- verify the SME requirement under the client's rules
- obtain the required SME and management approvals
- attach the SME record to the assessment evidence
- retain all normal assessment signatures and controls

### Training Permit

The source permit pathway was used for a new starter or trainee who had not yet completed the required formal training.

The sequence included:

- management approval to issue the permit
- applicant reads and acknowledges the permit conditions
- initial permit is submitted or recorded
- trainee develops under an experienced operator or workplace trainer
- operating hours are recorded
- trainer-assessor reviews development and readiness
- trainee may progress under the client's controlled restrictions
- hours continue to be logged
- workplace manager signs the required hours or development record
- candidate is then considered for the next NRT or VOC pathway
- completed permit is submitted and closed out

The source did not provide a universal numeric threshold for a sufficient number of hours. Dustin & Diesel must therefore allow the client to configure or record the approved rule rather than invent one.

### Operator Proficiency Assessment

The original workflow required recurring operator proficiency assessments.

The pathway included:

- verify the person already holds the required VOC for the equipment
- assess the required skill areas
- record the specified rating and a comment for each required area
- create a development plan with supervisor input if a major skill gap is identified
- obtain all required human signatures
- close out and route the record

The source did not define a universal threshold for a major skill gap. Dustin & Diesel must not invent one.

### Field Interaction

The original workflow already used a digital form.

The sequence included:

- perform the interaction in the field
- complete the form
- attach evidence or photos where required
- obtain the person's signature
- submit or route the completed form
- update the recurring compliance count

### External Training Request

The source process included:

- identify an external training need
- complete the request with the supervisor or manager
- assist with dates and logistics without taking over another person's approval responsibilities
- complete the request electronically where required
- obtain the configured approval chain
- submit to the training-processing function
- track until booked or resolved

## Document Close-Out

The original workflow contained repeated scanning, self-email, review, file renaming and deep folder navigation.

Dustin & Diesel should simplify this into one close-out sequence:

1. Confirm the document is complete.
2. Confirm all required signatures and approvals.
3. Confirm required dates, times, hours, comments and attachments.
4. Generate or display the agreed file name.
5. Display the correct destination for the document type.
6. Send or file using the approved client method.
7. Record when it was filed or sent.
8. Keep the item open until the filing step is complete.

## Training Matrix

The original source required a weekly matrix process and repeated spreadsheet formatting.

Dustin & Diesel should provide a reusable digital matrix view and export/print options so users do not rebuild the same view each time.

The matrix should support filtering by site, department, role, worker and requirement.

## Recurring compliance tasks

The source environment used recurring minimums for specific tasks during a swing or reporting period.

Dustin & Diesel should support configurable counters rather than hard-coding one company's targets.

For the Perth Training demonstration, the seeded configuration can demonstrate:

- GAP report completed for the period
- training matrix current
- field interaction target
- operator proficiency target

The actual target values must be client configuration in production.

## Handover and end-of-period close

The original workflow required a structured handover between rotating trainers.

Dustin & Diesel should generate handover content from the live work queue, including:

- incomplete assessments
- outstanding signatures
- evidence not yet filed
- open permits
- open training requests
- recurring task status
- new starter preparation if used by the client
- next action
- owner
- due date

Operational tasks outside the training system, such as vehicle or office checks, may be configurable checklist items rather than core product logic.

## Source-supported design lessons

- Sequence the work instead of adding another disconnected dashboard.
- Gate early so prerequisites are found before assessment starts.
- Keep Delivered, Paperwork Checked and Filed or Sent as separate states.
- Make long-running permits visible across handovers.
- Generate handover from current work rather than memory.
- Use standard file naming and routing rules.
- Prefer a simple import/export workflow before complex API writes.
- Run read-only integrations before write integrations.
- Never let automation sign, determine competency or silently alter a controlled form.

## Open questions retained from the source audit

These must remain configurable or unresolved until the relevant client confirms them:

- exact destination for some assessment types
- exact storage or distribution rule for matrix evidence
- downstream processing steps after evidence submission
- NRT-specific signature blocks inside controlled RTO forms
- approved permit-hours threshold, if any
- approved trigger for a proficiency development plan
- handling and ownership of hold or query queues
- detailed RTO agreement responsibilities
- retention and disposal rules
- full controlled procedures not available in the reviewed source set
