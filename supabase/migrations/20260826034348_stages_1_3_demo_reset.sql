-- RECONSTRUCTED CURRENT-SCHEMA BASELINE — TABLES PART 2
-- Historical version retained for remote-history alignment.

CREATE TABLE public.assessments (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  work_item_id uuid NOT NULL,
  fixture_key text,
  human_outcome dd_human_outcome DEFAULT 'Pending'::dd_human_outcome NOT NULL,
  outcome_entered_by_user_id uuid,
  outcome_entered_at timestamp with time zone,
  outcome_note text,
  source_system_id uuid,
  source_record_id text,
  source_timestamp timestamp with time zone,
  last_sync_at timestamp with time zone,
  sync_state dd_sync_state DEFAULT 'Manual'::dd_sync_state NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.assessment_steps (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  assessment_id uuid NOT NULL,
  fixture_key text,
  step_name text NOT NULL,
  step_state dd_step_state DEFAULT 'Pending'::dd_step_state NOT NULL,
  completed_by_user_id uuid,
  completed_at timestamp with time zone,
  notes text,
  sort_order integer DEFAULT 0 NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.assessment_signatures (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  assessment_id uuid NOT NULL,
  fixture_key text,
  signer_role text NOT NULL,
  is_required boolean DEFAULT true NOT NULL,
  signed_at timestamp with time zone,
  signed_by_display_name text,
  signature_reference text,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.training_permits (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  work_item_id uuid NOT NULL,
  person_id uuid NOT NULL,
  fixture_key text,
  permit_code text NOT NULL,
  equipment_or_task text NOT NULL,
  issue_date date NOT NULL,
  approval_state dd_approval_state DEFAULT 'Pending'::dd_approval_state NOT NULL,
  approved_by_user_id uuid,
  approved_at timestamp with time zone,
  workplace_trainer_display text,
  progression_rule text,
  progression_status text DEFAULT 'Developing'::text NOT NULL,
  management_signoff_state dd_approval_state DEFAULT 'Pending'::dd_approval_state NOT NULL,
  management_signed_by_user_id uuid,
  management_signed_at timestamp with time zone,
  next_action text NOT NULL,
  source_system_id uuid,
  source_record_id text,
  source_timestamp timestamp with time zone,
  last_sync_at timestamp with time zone,
  sync_state dd_sync_state DEFAULT 'Manual'::dd_sync_state NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.permit_hours (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  training_permit_id uuid NOT NULL,
  fixture_key text,
  activity_date date NOT NULL,
  hours numeric(7,2) NOT NULL,
  recorded_by_user_id uuid,
  notes text,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  equipment_or_task text,
  workplace_trainer_display text
);

CREATE TABLE public.evidence_items (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  work_item_id uuid NOT NULL,
  fixture_key text,
  evidence_type text NOT NULL,
  is_required boolean DEFAULT true NOT NULL,
  is_complete boolean DEFAULT false NOT NULL,
  evidence_reference text,
  destination text,
  captured_at timestamp with time zone,
  source_system_id uuid,
  source_record_id text,
  source_timestamp timestamp with time zone,
  last_sync_at timestamp with time zone,
  sync_state dd_sync_state DEFAULT 'Manual'::dd_sync_state NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.closeout_items (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  work_item_id uuid NOT NULL,
  fixture_key text,
  signatures_complete boolean DEFAULT false NOT NULL,
  fields_checked boolean DEFAULT false NOT NULL,
  attachments_complete boolean DEFAULT false NOT NULL,
  agreed_file_name text,
  destination text,
  filed_or_sent_at timestamp with time zone,
  query_reason text,
  checked_by_user_id uuid,
  checked_at timestamp with time zone,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.training_requests (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  person_id uuid NOT NULL,
  work_item_id uuid,
  fixture_key text,
  request_type text NOT NULL,
  approval_state dd_approval_state DEFAULT 'Pending'::dd_approval_state NOT NULL,
  requested_by_user_id uuid,
  approved_by_user_id uuid,
  approved_at timestamp with time zone,
  provider_status text DEFAULT 'Not Booked'::text NOT NULL,
  due_date date,
  next_action text NOT NULL,
  source_system_id uuid,
  source_record_id text,
  source_timestamp timestamp with time zone,
  last_sync_at timestamp with time zone,
  sync_state dd_sync_state DEFAULT 'Manual'::dd_sync_state NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  request_details text,
  supervisor_approval_state dd_approval_state DEFAULT 'Pending'::dd_approval_state NOT NULL,
  supervisor_approved_by_user_id uuid,
  supervisor_approved_at timestamp with time zone,
  manager_approval_state dd_approval_state DEFAULT 'Pending'::dd_approval_state NOT NULL,
  manager_approved_by_user_id uuid,
  manager_approved_at timestamp with time zone,
  provider_name text,
  scheduled_start_date date,
  scheduled_end_date date,
  logistics_note text,
  evidence_received_at timestamp with time zone,
  processing_state text DEFAULT 'Requested'::text NOT NULL
);

CREATE TABLE public.recurring_tasks (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  site_id uuid,
  fixture_key text,
  task_name text NOT NULL,
  period_start date NOT NULL,
  period_end date NOT NULL,
  target_count integer DEFAULT 1 NOT NULL,
  current_count integer DEFAULT 0 NOT NULL,
  owner_app_user_id uuid,
  due_date date,
  status text NOT NULL,
  next_action text,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.imports (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  source_system_id uuid NOT NULL,
  fixture_key text,
  import_type text NOT NULL,
  source_file_name text,
  source_timestamp timestamp with time zone,
  imported_at timestamp with time zone DEFAULT now() NOT NULL,
  imported_by_user_id uuid,
  record_count integer DEFAULT 0 NOT NULL,
  sync_state dd_sync_state DEFAULT 'Current'::dd_sync_state NOT NULL,
  notes text
);

CREATE TABLE public.sync_events (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  source_system_id uuid,
  fixture_key text,
  event_type text NOT NULL,
  started_at timestamp with time zone NOT NULL,
  completed_at timestamp with time zone,
  sync_state dd_sync_state NOT NULL,
  records_read integer DEFAULT 0 NOT NULL,
  records_written integer DEFAULT 0 NOT NULL,
  error_message text,
  created_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.audit_events (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  organisation_id uuid NOT NULL,
  actor_app_user_id uuid,
  entity_type text NOT NULL,
  entity_id uuid NOT NULL,
  action text NOT NULL,
  previous_state text,
  new_state text,
  source_system_id uuid,
  source_record_id text,
  evidence_reference text,
  approval_state text,
  reason text,
  occurred_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.app_configuration (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  fixture_key text,
  config_key text NOT NULL,
  config_value jsonb NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);
