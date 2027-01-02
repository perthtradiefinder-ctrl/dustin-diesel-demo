# Dustin & Diesel Integration Catalogue

## Integration principle

Dustin & Diesel should not depend on one training vendor.

Every client adapter should use the least invasive approved method available. A practical priority is:

1. Read-only API integration where supported and approved.
2. Approved CSV, Excel or report import where API access is unavailable.
3. Approved secure file or document-folder integration.
4. Controlled email or workflow routing where required.
5. Write-back only after read-only operation is proven and the client and vendor approve it.

The dashboard must retain the source-system identity for imported or synchronised records.

## STEMS suite

### Stems One

Current vendor documentation describes Stems One as a safety and compliance platform that includes personnel and training-record management.

Stems publishes a Stems One API for third-party integration. The API uses API clients, access tokens and company context. It is capable of querying and managing company data, subject to the client's authorised scopes and vendor configuration.

Possible Dustin & Diesel use:

- personnel lookup
- training requirement lookup
- completed training lookup
- GAP data
- matrix data
- read-only readiness support
- approved training-record write-back in a later controlled phase

Do not assume a specific endpoint is available in a client's tenant until it is confirmed.

Official references:

- https://stems.com.au/
- https://api.stemsone.com/

### Comply One

Current vendor material describes Comply One as a configurable forms platform with mobile and offline use, notifications, role permissions, dashboards and integration capability.

Possible Dustin & Diesel use:

- field forms
- Candidate Ready capture
- Operator Proficiency forms
- permit forms
- evidence or photo capture
- form-status feed
- completion notifications

Official reference:

- https://stems.com.au/comply-one/

### LMS One

Current vendor material describes LMS One as integrated with Stems One for online learning, training tracking, role-based requirements, reminders and matrix reporting.

Possible Dustin & Diesel use:

- online training completion
- induction status
- course assignment state
- training expiry information

Official reference:

- https://stems.com.au/lms-one/

## INX / Quartex / InTuition

Existing research and current vendor material show INX or Quartex training and compliance products supporting role-based training, competencies and integration. Public release documentation describes training, forms, competency and role APIs, plus integrations with Moodle.

Possible Dustin & Diesel use:

- worker and role data
- training and compliance requirements
- competency status
- prerequisites
- assessment evidence
- approved completed-assessment PDF flow
- synchronised training completion

Treat the exact current product name, API scope and tenant permissions as a discovery item for each client.

Official reference:

- https://www.inxsoftware.com/

## Cloud Assess

Cloud Assess currently advertises training, assessment, evidence, skills-matrix, student-management, mobile/offline and integration functionality.

Its current product information states that API keys can be generated for external integrations and identifies native connections including aXcelerate and VETtrak.

Possible Dustin & Diesel use:

- learner or worker status
- skills matrix
- assessment workflow
- evidence and logbooks
- mobile and offline field assessment
- training progression

Official reference:

- https://cloudassess.com/explore/

## aXcelerate

Existing official-source research identifies aXcelerate as an Australian SMS/LMS platform used heavily in VET and RTO operations. It supports API access, enrolments, assessments, work-based learning, learner/supervisor interactions and offline observation-assessment workflows.

Possible Dustin & Diesel use:

- student or participant records
- enrolments
- training events
- assessment status
- work-based learning and logbook evidence
- RTO reporting handoff
- external training requests

Do not describe aXcelerate as a mine-site work-authorisation system unless a specific client configuration proves that role.

Official references:

- https://www.axcelerate.com.au/
- https://support.axcelerate.com.au/

## VETtrak

VETtrak is an RTO and student-management platform and has been included in the existing training-systems research as a potential integration target.

Possible Dustin & Diesel use:

- student and enrolment records
- training program data
- RTO evidence or completion handoff
- client or employer training reporting

Any direct API or web-service use must be validated against the client's VETtrak deployment and current vendor terms before build.

Official reference:

- https://www.vettrak.com.au/

## TUTIS

Existing official-source research identifies TUTIS Enterprise for workforce competency in asset-intensive industries including mining and TUTIS Train for RTO training management.

TUTIS product material describes REST API integration and CSV bulk integration.

Possible Dustin & Diesel use:

- workforce skills and competency data
- onboarding and mobilisation status
- prerequisite evidence
- training and assessment status
- RTO records
- site-readiness information where configured

Official reference:

- https://tutis.com.au/

## Egnyte

Egnyte provides public APIs for file and folder operations, events and other integration workflows. Current developer documentation describes OAuth-secured file-system APIs that can create, read, update, move, copy, delete, download and list content.

Possible Dustin & Diesel use:

- locate controlled source forms
- route completed evidence
- create or update agreed evidence folders
- monitor approved evidence-folder changes
- retain destination references

For a first client pilot, displaying the approved destination and opening the correct folder may be safer than automated write access.

Official references:

- https://developers.egnyte.com/api-docs
- https://developers.egnyte.com/docs/file_system_management_api_documentation

## Microsoft 365

Microsoft 365 can support a broad integration layer around a client's existing systems.

Possible components include:

- Excel for controlled imports, exports and templates
- SharePoint for controlled lists and documents
- Outlook for approved routing and reminders
- Teams for approved operational notifications
- Power Automate for routing, approval and reminder workflows
- Power BI for management reporting
- Microsoft Graph for authorised data and document integrations

Dustin & Diesel should use Microsoft tooling only where it fits the client's approved architecture. Do not require Microsoft 365 for the generic product to function.

Official reference:

- https://learn.microsoft.com/graph/

## Other systems to keep integration-ready

Depending on client environment, future adapters may include:

- SAP SuccessFactors Learning
- Moodle
- Damstra / Ideagen Workforce Safety
- contractor and site-access systems
- HRIS platforms
- document-management systems
- secure cloud storage
- RTO student-management systems
- approved email services

## Integration contract for the product

Every adapter should define:

- system name
- authoritative data owned by that system
- read fields
- write fields, if any
- authentication method
- user or service-account model
- sync frequency
- offline behaviour
- failure behaviour
- audit logging
- conflict handling
- source timestamp
- record identifier
- permitted destination
- human approval required before a write

If sync fails, the dashboard should show Pending or Query. It must not silently promote a worker to a compliant or authorised state.
