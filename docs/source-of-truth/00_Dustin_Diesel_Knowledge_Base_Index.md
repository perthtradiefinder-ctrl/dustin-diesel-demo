# Dustin & Diesel Training Operations Knowledge Base

## Purpose

This is the master index for the Dustin & Diesel training-operations project.

Dustin & Diesel is a fictional demonstration brand for a configurable mining, civil and high-risk training operations dashboard. The project is designed to show how trainer and assessor administration can be simplified without replacing a client's approved training, compliance, HR, document-management or learning systems.

The operational workflow is derived primarily from an audited trainer-assessor workflow used in an Ozland mining context. That source is retained as historical workflow evidence only. The Dustin & Diesel product must be described generically so it can be presented to other mining companies, contractors, RTOs and training organisations.

## Locked demonstration settings

- Brand: Dustin & Diesel
- Trainer: Mak
- Demonstration site: Perth Training
- Candidate data: entirely synthetic
- Employee IDs: synthetic
- Licences, tickets, competencies, training records and expiry dates: synthetic
- Signatures and approvals: synthetic demonstration records only
- Site, department and roster data: synthetic
- No real Ozland employee or candidate records are to be loaded into the demonstration
- Real software names may be shown only as integration examples

## Product principle

The dashboard is an operating layer, not the final authority.

It should help a trainer or training team:

- see what work is required
- prioritise candidates
- check readiness before starting
- track training and assessment pathways
- track signatures and missing evidence
- close out paperwork correctly
- route evidence to the client's existing system
- maintain a training matrix view
- track swing or period compliance tasks
- prepare handover and reporting

It must not independently decide:

- competency
- assessment pass or fail
- safe operation
- site access
- work authorisation
- assessor professional judgement
- disciplinary or employment action

Those decisions remain with authorised people under the client's controlled procedures.

## Source priority

When building or modifying the Dustin & Diesel demonstration, use the sources in this order:

1. `01_Dustin_Diesel_Product_Brief.md`
2. `02_Ozland_Workflow_Reference_Sanitised.md`
3. `03_Dustin_Diesel_Dashboard_Functional_Spec.md`
4. `04_Dustin_Diesel_Integration_Catalogue.md`
5. `05_Dustin_Diesel_Security_Demo_Data_and_Governance.md`
6. `06_Dustin_Diesel_ROI_and_Pilot_Measurement.md`
7. `07_Dustin_Diesel_Project_Build_Instructions.md`
8. `08_Scrape_Manifest_and_Source_Register.md`

If any source conflicts with a client's approved procedure, form, legislation, RTO requirement or authorised system of record, the approved client source wins.

## Core workflow sequence

The generic workflow is:

1. Import or retrieve training gaps and current requirements.
2. Confirm who is available or on site.
3. Build the training work plan.
4. Run a Candidate Ready Check.
5. If blocked, record the missing prerequisite and do not progress the assessment.
6. If ready, conduct the required training or assessment pathway.
7. Record human outcomes and required signatures.
8. Separate delivered, paperwork-checked and filed/sent status.
9. Route completed evidence to the client's official destination.
10. Update the matrix and operational counters.
11. Track open permits, incomplete work and follow-up actions.
12. Generate end-of-period handover and reporting.

## Core training pathways

The first demonstration should support:

- Nationally Recognised Training tracking
- Verification of Competency
- Subject Matter Expert supported assessment
- Training Permit and supervised-hours tracking
- Operator Proficiency Assessment
- Field Interaction
- External Training Request
- Document Close-Out
- Training Matrix
- Training GAP management
- Candidate Ready Check
- Handover and end-of-period reporting

Optional future pathways can include familiarisation, onboarding, RPL, remedial training and reassessment where a client procedure supports them.

## Integration philosophy

Dustin & Diesel must be vendor-neutral.

It may connect to or exchange data with systems such as:

- STEMS One
- Comply One
- LMS One
- INX / Quartex / InTuition
- Cloud Assess
- aXcelerate
- VETtrak
- TUTIS
- Egnyte
- Microsoft 365
- SharePoint
- Outlook
- Teams
- Power Automate
- Power BI
- approved HR, LMS, document-management and workforce systems

Where an API is unavailable or not approved, use controlled import/export through CSV, Excel, approved reports, secure file folders or other client-approved methods.

## Build focus

The first build should be deliberately stripped down. It should prove the operating workflow before adding complex automation.

The key value is not a large feature count. The value is making the trainer's work visible, sequenced, gated, traceable and easier to close out.
