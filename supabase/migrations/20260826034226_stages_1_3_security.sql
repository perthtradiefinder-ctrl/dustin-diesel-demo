-- RECONSTRUCTED CURRENT-SCHEMA BASELINE — TABLES PART 1
-- Historical version retained for remote-history alignment.

CREATE TABLE public.organisations (
  id uuid NOT NULL,
  fixture_key text,
  name text NOT NULL,
  is_demo boolean DEFAULT false NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.sites (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  fixture_key text,
  name text NOT NULL,
  timezone text DEFAULT 'Australia/Perth'::text NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.departments (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  fixture_key text,
  name text NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.roles (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  fixture_key text,
  name text NOT NULL,
  department_id uuid,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.app_users (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  fixture_key text,
  auth_user_id uuid,
  display_name text NOT NULL,
  app_role dd_app_role NOT NULL,
  is_active boolean DEFAULT true NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  site_id uuid
);

CREATE TABLE public.source_systems (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  fixture_key text,
  system_name text NOT NULL,
  mode text NOT NULL,
  is_mock boolean DEFAULT true NOT NULL,
  authoritative_for text,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.people (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  site_id uuid NOT NULL,
  department_id uuid,
  role_id uuid,
  fixture_key text,
  candidate_code text NOT NULL,
  display_name text NOT NULL,
  availability_state text DEFAULT 'Unknown'::text NOT NULL,
  supervisor_app_user_id uuid,
  source_system_id uuid,
  source_record_id text,
  source_timestamp timestamp with time zone,
  last_sync_at timestamp with time zone,
  sync_state dd_sync_state DEFAULT 'Manual'::dd_sync_state NOT NULL,
  import_batch_id uuid,
  notes text,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.requirements (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  fixture_key text,
  code text NOT NULL,
  name text NOT NULL,
  category text NOT NULL,
  default_pathway dd_pathway_type,
  expiry_warning_days integer DEFAULT 30 NOT NULL,
  is_active boolean DEFAULT true NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.person_requirements (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  person_id uuid NOT NULL,
  requirement_id uuid NOT NULL,
  fixture_key text,
  status dd_requirement_status NOT NULL,
  completed_at date,
  expiry_date date,
  active boolean DEFAULT true NOT NULL,
  source_system_id uuid,
  source_record_id text,
  source_timestamp timestamp with time zone,
  last_sync_at timestamp with time zone,
  sync_state dd_sync_state DEFAULT 'Manual'::dd_sync_state NOT NULL,
  import_batch_id uuid,
  notes text,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.work_items (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  person_id uuid NOT NULL,
  requirement_id uuid,
  person_requirement_id uuid,
  fixture_key text,
  pathway_type dd_pathway_type NOT NULL,
  status dd_workflow_status NOT NULL,
  status_changed_at timestamp with time zone DEFAULT now() NOT NULL,
  due_date date,
  available boolean DEFAULT false NOT NULL,
  blocking_prerequisite boolean DEFAULT false NOT NULL,
  priority dd_priority DEFAULT 'Normal'::dd_priority NOT NULL,
  planned_date date,
  ready_check_at timestamp with time zone,
  delivered_at timestamp with time zone,
  paperwork_checked_at timestamp with time zone,
  filed_or_sent_at timestamp with time zone,
  closed_at timestamp with time zone,
  destination text,
  outstanding_action text NOT NULL,
  owner_app_user_id uuid,
  source_system_id uuid,
  source_record_id text,
  source_timestamp timestamp with time zone,
  last_sync_at timestamp with time zone,
  sync_state dd_sync_state DEFAULT 'Manual'::dd_sync_state NOT NULL,
  import_batch_id uuid,
  notes text,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.ready_checks (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  work_item_id uuid NOT NULL,
  fixture_key text,
  result dd_ready_result DEFAULT 'Pending'::dd_ready_result NOT NULL,
  checked_by_user_id uuid,
  checked_at timestamp with time zone,
  blocked_reason text,
  next_action text,
  manager_approval_state dd_approval_state DEFAULT 'Not Required'::dd_approval_state NOT NULL,
  approved_by_user_id uuid,
  approved_at timestamp with time zone,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  verification_required boolean DEFAULT false NOT NULL,
  verification_reason text
);

CREATE TABLE public.ready_check_items (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  ready_check_id uuid NOT NULL,
  fixture_key text,
  control_name text NOT NULL,
  is_required boolean DEFAULT true NOT NULL,
  is_met boolean,
  reason text,
  next_action text,
  sort_order integer DEFAULT 0 NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  source_system_id uuid,
  source_timestamp timestamp with time zone,
  last_sync_at timestamp with time zone,
  sync_state dd_sync_state DEFAULT 'Manual'::dd_sync_state NOT NULL
);
