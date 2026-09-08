# Dustin & Diesel Security, Demo Data and Governance

## Demonstration-data rule

The Dustin & Diesel demonstration must contain only synthetic operational data.

Do not load real candidate or employee records from Ozland or another organisation into the demo.

Synthetic fields include:

- names
- employee IDs
- contact details
- departments
- roles
- rosters
- licences
- tickets
- USIs
- competency records
- training history
- expiry dates
- supervisor assignments
- assessment results
- signatures
- evidence references
- permit hours
- notes

No synthetic record should accidentally reuse a real person's complete identity.

## Branding rule

The demo brand is Dustin & Diesel.

The demo site is Perth Training.

The trainer is Mak.

Real software names can be shown in an Integrations or Source System field when demonstrating interoperability.

Ozland should appear only in source-provenance material explaining where the original workflow study came from. The public-facing Dustin & Diesel demo should not imply endorsement, partnership or ownership by Ozland.

## System boundary

The dashboard prepares, coordinates and tracks work.

A client's approved corporate training or RTO system remains authoritative for final records unless the client explicitly defines another architecture.

The dashboard must not independently:

- declare a person competent
- award a formal qualification
- approve a VOC
- authorise operation of plant
- grant site access
- sign on behalf of a human
- alter an assessor's professional judgement
- bypass a blocked prerequisite

## Fail-closed behaviour

Where a required control is missing, expired, unavailable or unsynchronised, use a state such as:

- Blocked
- Pending
- Query
- Verification Required

Do not infer approval from missing data.

## Minimum production security design

A future production build should include:

- secure authentication
- role-based access control
- least privilege
- separation between client organisations
- separation between sites where required
- encrypted transport
- secure storage
- audit logging
- source-system references
- version control for configured forms and rules
- controlled export permissions
- restricted write integrations
- service accounts rather than personal credentials where appropriate
- credential rotation
- logging of integration errors
- backup and recovery
- retention and disposal policy
- privacy review
- records-management review
- incident response

## API control

Use read-only access first.

Before any write integration:

- confirm the official endpoint or import method
- confirm tenant licensing
- confirm scope
- confirm the account used for writes
- confirm who is recorded as the author
- confirm auditability
- confirm rollback or correction process
- confirm client IT and training-governance approval

Never test a destructive or record-creating API against a live client system just to prove connectivity.

## Controlled forms

The demo may reproduce the concept of workflow forms but must not silently modify a client's controlled form and then present it as approved.

For production:

- preserve the approved fields and wording
- preserve signature and approval requirements
- preserve version identification
- preserve evidence requirements
- record who approved the digital equivalent

## Human decision record

The system may store a human-entered outcome, but it must keep the distinction between:

- system-calculated administrative status
- evidence completeness
- trainer or assessor judgement
- manager approval
- final source-system record

## Audit expectations

Important records should be reconstructable.

Capture where appropriate:

- timestamp
- actor
- previous state
- new state
- source system
- source record ID
- import time
- evidence reference
- approval state
- reason for override or exception

## Demo environment controls

For the Dustin & Diesel public demonstration:

- no live client API credentials
- no real employee data
- no real signatures
- no real USIs or licence numbers
- no confidential source documents exposed through public download links
- no live write-back to STEMS, INX, RTO software or document systems
- integration buttons may use mocked connectors or clearly labelled test data
- reset should restore the synthetic seeded dataset

## Accessibility and field usability

The field interface should not rely on colour alone.

Use written labels for status and include:

- large tap targets
- clear action text
- readable type
- keyboard-accessible controls where applicable
- accessible export formats
- visible sync or freshness state
- simple error messages

## Governance questions before production

Before a real customer deploys Dustin & Diesel, confirm:

- authoritative system of record
- record owner
- privacy classification
- retention requirements
- approved forms and versions
- competency decision authority
- site-access decision authority
- integration scopes
- SSO or identity requirements
- offline-device policy
- mobile-device management requirements
- evidence storage destination
- audit-log retention
- disaster recovery
- support ownership
- change-control process
