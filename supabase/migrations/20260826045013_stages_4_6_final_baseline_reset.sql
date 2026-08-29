-- RECONSTRUCTED CURRENT-SCHEMA BASELINE — SECURITY INVOKER VIEWS
-- Historical version retained for remote-history alignment.

CREATE OR REPLACE VIEW public.v_dashboard_requirement_feed WITH (security_invoker=true) AS
 SELECT pr.id AS person_requirement_id,
    pr.organisation_id,
    p.id AS person_id,
    pr.status,
    pr.expiry_date,
    p.availability_state
   FROM person_requirements pr
     JOIN people p ON p.id = pr.person_id
  WHERE pr.active;

CREATE OR REPLACE VIEW public.v_field_interaction_counts WITH (security_invoker=true) AS
 SELECT organisation_id,
    person_id,
    period_key,
    count(*) FILTER (WHERE form_state = 'Complete'::dd_step_state)::integer AS completed_count,
    max(interaction_date) AS last_interaction_date
   FROM field_interactions
  GROUP BY organisation_id, person_id, period_key;

CREATE OR REPLACE VIEW public.v_handover_requirement_feed WITH (security_invoker=true) AS
 SELECT wi.id AS work_item_id,
    wi.person_requirement_id,
    pr.status AS requirement_status,
    wi.status AS work_status,
    wi.outstanding_action
   FROM work_items wi
     LEFT JOIN person_requirements pr ON pr.id = wi.person_requirement_id
  WHERE wi.status <> 'Closed'::dd_workflow_status;

CREATE OR REPLACE VIEW public.v_human_outcomes_ui WITH (security_invoker=true) AS
 SELECT ho.id,
    ho.organisation_id,
    ho.pathway_run_id,
    ho.work_item_id,
    ho.fixture_key,
    ho.outcome,
    ho.actor_app_user_id,
    ho.recorded_at,
    ho.outcome_note,
    ho.evidence_reference,
    ho.is_current,
    ho.inconsistency_flag,
    ho.inconsistency_reason,
    ho.flagged_at,
    ho.created_at,
    u.display_name AS actor_name,
    pd.pathway_type
   FROM human_outcomes ho
     JOIN app_users u ON u.id = ho.actor_app_user_id
     JOIN pathway_runs pr ON pr.id = ho.pathway_run_id
     JOIN pathway_definitions pd ON pd.id = pr.pathway_definition_id;

CREATE OR REPLACE VIEW public.v_matrix WITH (security_invoker=true) AS
 SELECT p.id AS person_id,
    p.candidate_code,
    p.display_name,
    s.name AS site_name,
    d.name AS department_name,
    r.name AS role_name,
    pr.id AS person_requirement_id,
    req.code AS requirement_code,
    req.name AS requirement_name,
    pr.status,
    pr.expiry_date,
    pr.sync_state
   FROM person_requirements pr
     JOIN people p ON p.id = pr.person_id
     JOIN sites s ON s.id = p.site_id
     LEFT JOIN departments d ON d.id = p.department_id
     LEFT JOIN roles r ON r.id = p.role_id
     JOIN requirements req ON req.id = pr.requirement_id
  WHERE pr.active;

CREATE OR REPLACE VIEW public.v_pathway_runs_ui WITH (security_invoker=true) AS
 SELECT prun.id AS pathway_run_id,
    prun.work_item_id,
    pd.pathway_type,
    pd.display_name AS pathway_name,
    pd.requires_human_outcome,
    wi.status AS work_status,
    wi.outstanding_action AS next_action,
    wi.priority,
    wi.due_date,
    wi.person_id,
    req.code AS requirement_code,
    req.name AS requirement_name,
    p.candidate_code,
    p.display_name AS candidate_name,
    prun.equipment_or_task,
    prun.scheduled_date,
    prun.provider_or_location,
    ( SELECT count(*) AS count
           FROM pathway_step_records psr
          WHERE psr.pathway_run_id = prun.id) AS step_count,
    ( SELECT count(*) AS count
           FROM pathway_step_records psr
          WHERE psr.pathway_run_id = prun.id AND psr.step_state = 'Complete'::dd_step_state) AS completed_steps,
    ho.outcome AS current_human_outcome,
    ho.recorded_at AS outcome_recorded_at,
    ho.inconsistency_flag AS outcome_inconsistency,
    ho.inconsistency_reason
   FROM pathway_runs prun
     JOIN pathway_definitions pd ON pd.id = prun.pathway_definition_id
     JOIN work_items wi ON wi.id = prun.work_item_id
     LEFT JOIN requirements req ON req.id = wi.requirement_id
     JOIN people p ON p.id = wi.person_id
     LEFT JOIN human_outcomes ho ON ho.pathway_run_id = prun.id AND ho.is_current;

CREATE OR REPLACE VIEW public.v_pathway_step_detail WITH (security_invoker=true) AS
 SELECT psr.id AS pathway_step_record_id,
    psr.organisation_id,
    psr.pathway_run_id,
    psd.step_key,
    psd.step_name,
    psd.sort_order,
    psd.is_required,
    psd.requires_human_action,
    psd.guidance,
    psr.step_state,
    psr.completed_by_user_id,
    u.display_name AS completed_by,
    psr.completed_at,
    psr.evidence_reference,
    psr.notes
   FROM pathway_step_records psr
     JOIN pathway_step_definitions psd ON psd.id = psr.step_definition_id
     LEFT JOIN app_users u ON u.id = psr.completed_by_user_id;

CREATE OR REPLACE VIEW public.v_people_operational WITH (security_invoker=true) AS
 SELECT p.id AS person_id,
    p.fixture_key AS person_fixture_key,
    p.candidate_code,
    p.display_name,
    s.name AS site_name,
    d.name AS department_name,
    r.name AS role_name,
    p.availability_state,
    p.sync_state,
    ss.system_name AS source_system,
    p.last_sync_at
   FROM people p
     JOIN sites s ON s.id = p.site_id
     LEFT JOIN departments d ON d.id = p.department_id
     LEFT JOIN roles r ON r.id = p.role_id
     LEFT JOIN source_systems ss ON ss.id = p.source_system_id;

CREATE OR REPLACE VIEW public.v_people_profile_header WITH (security_invoker=true) AS
 SELECT p.id AS person_id,
    p.candidate_code,
    p.display_name,
    s.name AS site_name,
    d.name AS department_name,
    r.name AS role_name,
    sup.display_name AS supervisor_name,
    p.availability_state,
    ss.system_name AS source_system,
    p.source_record_id,
    p.source_timestamp,
    p.last_sync_at,
    p.sync_state,
    p.notes
   FROM people p
     JOIN sites s ON s.id = p.site_id
     LEFT JOIN departments d ON d.id = p.department_id
     LEFT JOIN roles r ON r.id = p.role_id
     LEFT JOIN app_users sup ON sup.id = p.supervisor_app_user_id
     LEFT JOIN source_systems ss ON ss.id = p.source_system_id;

CREATE OR REPLACE VIEW public.v_people_requirements WITH (security_invoker=true) AS
 SELECT p.id AS person_id,
    p.candidate_code,
    p.display_name,
    pr.id AS person_requirement_id,
    req.code AS requirement_code,
    req.name AS requirement_name,
    pr.status AS requirement_status,
    pr.expiry_date,
    pr.sync_state
   FROM person_requirements pr
     JOIN people p ON p.id = pr.person_id
     JOIN requirements req ON req.id = pr.requirement_id
  WHERE pr.active;

CREATE OR REPLACE VIEW public.v_ready_check_detail WITH (security_invoker=true) AS
 SELECT rc.id AS ready_check_id,
    rc.work_item_id,
    rc.result AS ready_check_result,
    rc.blocked_reason,
    rc.verification_required,
    rc.verification_reason,
    rc.next_action AS ready_check_next_action,
    rc.checked_at,
    p.candidate_code,
    p.display_name AS candidate_name,
    req.name AS requirement_name,
    wi.pathway_type,
    wi.status AS work_status,
    rci.id AS ready_check_item_id,
    rci.sort_order,
    rci.control_name,
    rci.is_required,
    rci.is_met,
    rci.reason,
    rci.next_action,
    ss.system_name AS source_system,
    rci.source_timestamp,
    rci.last_sync_at,
    rci.sync_state
   FROM ready_checks rc
     JOIN work_items wi ON wi.id = rc.work_item_id
     JOIN people p ON p.id = wi.person_id
     LEFT JOIN requirements req ON req.id = wi.requirement_id
     JOIN ready_check_items rci ON rci.ready_check_id = rc.id
     LEFT JOIN source_systems ss ON ss.id = rci.source_system_id;

CREATE OR REPLACE VIEW public.v_training_permit_summary WITH (security_invoker=true) AS
 SELECT tp.id,
    tp.organisation_id,
    tp.work_item_id,
    tp.person_id,
    tp.fixture_key,
    tp.permit_code,
    tp.equipment_or_task,
    tp.issue_date,
    tp.approval_state,
    tp.approved_by_user_id,
    tp.approved_at,
    tp.workplace_trainer_display,
    tp.progression_rule,
    tp.progression_status,
    tp.management_signoff_state,
    tp.management_signed_by_user_id,
    tp.management_signed_at,
    tp.next_action,
    tp.source_system_id,
    tp.source_record_id,
    tp.source_timestamp,
    tp.last_sync_at,
    tp.sync_state,
    tp.created_at,
    tp.updated_at,
    p.candidate_code,
    p.display_name AS candidate_name,
    COALESCE(sum(ph.hours), 0::numeric) AS total_hours,
    count(ph.id)::integer AS hour_entries
   FROM training_permits tp
     JOIN people p ON p.id = tp.person_id
     LEFT JOIN permit_hours ph ON ph.training_permit_id = tp.id
  GROUP BY tp.id, p.candidate_code, p.display_name;

CREATE OR REPLACE VIEW public.v_work_queue WITH (security_invoker=true) AS
 SELECT wi.id AS work_item_id,
    wi.fixture_key,
    wi.person_requirement_id,
    p.id AS person_id,
    p.candidate_code,
    p.display_name,
    d.name AS department_name,
    r.name AS role_name,
    req.name AS requirement_name,
    pr.status AS requirement_status,
    pr.expiry_date AS requirement_expiry_date,
    wi.pathway_type,
    wi.status,
    wi.priority,
    wi.due_date,
    wi.available,
    wi.blocking_prerequisite,
    wi.outstanding_action,
    au.display_name AS owner_name,
    ss.system_name AS source_system,
    wi.sync_state,
    wi.last_sync_at
   FROM work_items wi
     JOIN people p ON p.id = wi.person_id
     LEFT JOIN departments d ON d.id = p.department_id
     LEFT JOIN roles r ON r.id = p.role_id
     LEFT JOIN requirements req ON req.id = wi.requirement_id
     LEFT JOIN person_requirements pr ON pr.id = wi.person_requirement_id
     LEFT JOIN app_users au ON au.id = wi.owner_app_user_id
     LEFT JOIN source_systems ss ON ss.id = wi.source_system_id;

CREATE OR REPLACE VIEW public.v_work_queue_ui WITH (security_invoker=true) AS
 SELECT wi.id AS work_item_id,
    wi.fixture_key,
    p.id AS person_id,
    p.candidate_code,
    p.display_name AS candidate_name,
    req.name AS requirement_name,
    req.code AS requirement_code,
    wi.pathway_type,
    d.name AS department_name,
    r.name AS role_name,
    p.availability_state,
    wi.priority,
    wi.due_date,
    pr.expiry_date,
    wi.status,
    wi.blocking_prerequisite,
    ss.system_name AS source_system,
    wi.source_timestamp,
    wi.last_sync_at,
    wi.sync_state,
    au.display_name AS owner_name,
    wi.outstanding_action AS next_action,
    rc.id AS ready_check_id,
    rc.result AS ready_check_result,
    rc.verification_required,
    rc.verification_reason
   FROM work_items wi
     JOIN people p ON p.id = wi.person_id
     LEFT JOIN requirements req ON req.id = wi.requirement_id
     LEFT JOIN person_requirements pr ON pr.id = wi.person_requirement_id
     LEFT JOIN departments d ON d.id = p.department_id
     LEFT JOIN roles r ON r.id = p.role_id
     LEFT JOIN source_systems ss ON ss.id = wi.source_system_id
     LEFT JOIN app_users au ON au.id = wi.owner_app_user_id
     LEFT JOIN ready_checks rc ON rc.work_item_id = wi.id;

CREATE OR REPLACE VIEW public.v_dashboard_counts WITH (security_invoker=true) AS
 SELECT v_dashboard_requirement_feed.organisation_id,
    'Candidates'::text AS metric,
    count(DISTINCT v_dashboard_requirement_feed.person_id) AS metric_count
   FROM v_dashboard_requirement_feed
  GROUP BY v_dashboard_requirement_feed.organisation_id
UNION ALL
 SELECT v_dashboard_requirement_feed.organisation_id,
    'Expired Requirements'::text AS metric,
    count(*) AS metric_count
   FROM v_dashboard_requirement_feed
  WHERE v_dashboard_requirement_feed.status = 'Expired'::dd_requirement_status
  GROUP BY v_dashboard_requirement_feed.organisation_id
UNION ALL
 SELECT v_dashboard_requirement_feed.organisation_id,
    'Expiring Requirements'::text AS metric,
    count(*) AS metric_count
   FROM v_dashboard_requirement_feed
  WHERE v_dashboard_requirement_feed.status = 'Expiring'::dd_requirement_status
  GROUP BY v_dashboard_requirement_feed.organisation_id
UNION ALL
 SELECT v_dashboard_requirement_feed.organisation_id,
    'Required Not Completed'::text AS metric,
    count(*) AS metric_count
   FROM v_dashboard_requirement_feed
  WHERE v_dashboard_requirement_feed.status = 'Required Not Completed'::dd_requirement_status
  GROUP BY v_dashboard_requirement_feed.organisation_id;

CREATE OR REPLACE VIEW public.v_handover_open WITH (security_invoker=true) AS
 SELECT work_item_id,
    fixture_key,
    person_requirement_id,
    person_id,
    candidate_code,
    display_name,
    department_name,
    role_name,
    requirement_name,
    requirement_status,
    requirement_expiry_date,
    pathway_type,
    status,
    priority,
    due_date,
    available,
    blocking_prerequisite,
    outstanding_action,
    owner_name,
    source_system,
    sync_state,
    last_sync_at
   FROM v_work_queue
  WHERE status <> 'Closed'::dd_workflow_status;

CREATE OR REPLACE VIEW public.v_report_training_gap WITH (security_invoker=true) AS
 SELECT person_id,
    candidate_code,
    display_name,
    person_requirement_id,
    requirement_code,
    requirement_name,
    requirement_status,
    expiry_date,
    sync_state
   FROM v_people_requirements
  WHERE requirement_status = ANY (ARRAY['Expired'::dd_requirement_status, 'Expiring'::dd_requirement_status, 'Required Not Completed'::dd_requirement_status, 'Query'::dd_requirement_status]);
