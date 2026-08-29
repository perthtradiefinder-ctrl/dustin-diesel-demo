-- RECONSTRUCTED CURRENT-SCHEMA BASELINE — TABLES PART 3
-- Historical version retained for remote-history alignment.

CREATE TABLE public.pathway_definitions (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  fixture_key text,
  pathway_type dd_pathway_type NOT NULL,
  display_name text NOT NULL,
  description text,
  requires_human_outcome boolean DEFAULT false NOT NULL,
  active boolean DEFAULT true NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.pathway_step_definitions (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  pathway_definition_id uuid NOT NULL,
  fixture_key text,
  step_key text NOT NULL,
  step_name text NOT NULL,
  sort_order integer DEFAULT 0 NOT NULL,
  is_required boolean DEFAULT true NOT NULL,
  requires_human_action boolean DEFAULT false NOT NULL,
  guidance text,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.pathway_runs (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  work_item_id uuid NOT NULL,
  pathway_definition_id uuid NOT NULL,
  fixture_key text,
  equipment_or_task text,
  scheduled_date date,
  provider_or_location text,
  notes text,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.pathway_step_records (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  pathway_run_id uuid NOT NULL,
  step_definition_id uuid NOT NULL,
  fixture_key text,
  step_state dd_step_state DEFAULT 'Pending'::dd_step_state NOT NULL,
  completed_by_user_id uuid,
  completed_at timestamp with time zone,
  evidence_reference text,
  notes text,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.human_outcomes (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  pathway_run_id uuid NOT NULL,
  work_item_id uuid NOT NULL,
  fixture_key text,
  outcome dd_human_outcome NOT NULL,
  actor_app_user_id uuid NOT NULL,
  recorded_at timestamp with time zone DEFAULT now() NOT NULL,
  outcome_note text,
  evidence_reference text,
  is_current boolean DEFAULT true NOT NULL,
  inconsistency_flag boolean DEFAULT false NOT NULL,
  inconsistency_reason text,
  flagged_at timestamp with time zone,
  created_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.sme_pathway_controls (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  pathway_run_id uuid NOT NULL,
  fixture_key text,
  sme_display_name text,
  sme_role text,
  sme_requirement_verified boolean DEFAULT false NOT NULL,
  sme_evidence_reference text,
  sme_approval_state dd_approval_state DEFAULT 'Pending'::dd_approval_state NOT NULL,
  management_approval_state dd_approval_state DEFAULT 'Pending'::dd_approval_state NOT NULL,
  management_approved_by_user_id uuid,
  management_approved_at timestamp with time zone,
  next_action text DEFAULT 'Verify SME requirement and evidence.'::text NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.proficiency_reviews (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  pathway_run_id uuid NOT NULL,
  fixture_key text,
  prerequisite_voc_work_item_id uuid,
  rating_summary text,
  comments text,
  development_plan_required boolean DEFAULT false NOT NULL,
  rated_by_user_id uuid,
  rated_at timestamp with time zone,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);

CREATE TABLE public.development_actions (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  pathway_run_id uuid NOT NULL,
  fixture_key text,
  action_text text NOT NULL,
  action_status text DEFAULT 'Open'::text NOT NULL,
  created_by_user_id uuid NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  completed_by_user_id uuid,
  completed_at timestamp with time zone,
  notes text
);

CREATE TABLE public.field_interactions (
  id uuid NOT NULL,
  organisation_id uuid NOT NULL,
  pathway_run_id uuid NOT NULL,
  person_id uuid NOT NULL,
  fixture_key text,
  interaction_date date NOT NULL,
  period_key text NOT NULL,
  form_state dd_step_state DEFAULT 'Pending'::dd_step_state NOT NULL,
  evidence_reference text,
  participant_signature_reference text,
  submitted_at timestamp with time zone,
  recorded_by_user_id uuid,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL
);
