-- RECONSTRUCTED CURRENT-SCHEMA BASELINE — DETERMINISTIC READINESS SEED
-- Historical version retained for remote-history alignment.

CREATE OR REPLACE FUNCTION public.dd_seed_stage_4_6()
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare
  org_id uuid := public.dd_fixture_uuid('org:perth-training');
  source_manual uuid := public.dd_fixture_uuid('source:manual-demo');
  source_stems uuid := public.dd_fixture_uuid('source:stems-mock');
  source_lms uuid := public.dd_fixture_uuid('source:lms-one-mock');
  source_m365 uuid := public.dd_fixture_uuid('source:m365-mock');
  baseline_ts timestamptz := '2026-08-26 08:00:00+08';
begin
  delete from public.ready_check_items where organisation_id = org_id;

  insert into public.ready_check_items(
    id, organisation_id, ready_check_id, fixture_key, control_name,
    is_required, is_met, reason, next_action, sort_order,
    source_system_id, source_timestamp, last_sync_at, sync_state,
    created_at, updated_at
  )
  select
    public.dd_fixture_uuid('ready-item-v46:' || rc.fixture_key || ':' || c.ord),
    org_id,
    rc.id,
    'ready-item-v46:' || rc.fixture_key || ':' || c.ord,
    c.control_name,
    case
      when c.ord = 6 then wi.pathway_type in ('Operator Proficiency','SME-supported VOC')
      when c.ord = 9 then right(wi.fixture_key, 3)::int % 10 = 0
      else true
    end,
    case
      when wi.status = 'Blocked' and c.ord in (3,5,7) then false
      else true
    end,
    case
      when wi.status = 'Blocked' and c.ord = 3 then 'Perth Training site induction is missing or expired in the synthetic source.'
      when wi.status = 'Blocked' and c.ord = 5 then 'Required prerequisite training evidence is not current.'
      when wi.status = 'Blocked' and c.ord = 7 then 'Required licence/ticket evidence has not been verified.'
      when wi.status = 'Query' and c.ord = 1 then 'Online-learning source is stale and requires verification.'
      else null
    end,
    case
      when wi.status = 'Blocked' and c.ord = 3 then 'Complete or verify the Perth Training site induction before assessment.'
      when wi.status = 'Blocked' and c.ord = 5 then 'Locate current prerequisite evidence or complete the prerequisite before assessment.'
      when wi.status = 'Blocked' and c.ord = 7 then 'Verify approved licence/ticket evidence before assessment.'
      when wi.status = 'Query' and c.ord = 1 then 'Refresh the LMS record or manually verify the authoritative source before progressing.'
      else null
    end,
    c.ord,
    case c.ord
      when 1 then source_lms
      when 2 then source_stems
      when 3 then source_stems
      when 4 then source_manual
      when 5 then source_stems
      when 6 then source_stems
      when 7 then source_stems
      when 8 then source_m365
      else source_manual
    end,
    case when wi.status = 'Query' and c.ord = 1 then baseline_ts - interval '72 hours' else baseline_ts - interval '30 minutes' end,
    case when wi.status = 'Query' and c.ord = 1 then baseline_ts - interval '72 hours' else baseline_ts - interval '30 minutes' end,
    case
      when wi.status = 'Query' and c.ord = 1 then 'Stale'::public.dd_sync_state
      when c.ord in (4,9) then 'Manual'::public.dd_sync_state
      else 'Current'::public.dd_sync_state
    end,
    baseline_ts,
    baseline_ts
  from public.ready_checks rc
  join public.work_items wi on wi.id = rc.work_item_id
  cross join (values
    (1, 'Online learning complete'),
    (2, 'Company induction complete'),
    (3, 'Site/client induction complete'),
    (4, 'SOP/procedure requirements complete'),
    (5, 'Prerequisite training held'),
    (6, 'Prerequisite VOC held where required'),
    (7, 'Required licence/ticket held'),
    (8, 'Required approval present'),
    (9, 'Support/LLN note recorded where required')
  ) as c(ord, control_name)
  where rc.organisation_id = org_id;

  update public.ready_checks rc
  set
    verification_required = (wi.status = 'Query'),
    verification_reason = case when wi.status = 'Query' then 'One or more readiness controls require source verification before progression.' else null end,
    result = case
      when wi.status = 'Blocked' then 'Blocked'::public.dd_ready_result
      when wi.status in ('Ready Check Required','Query') then 'Pending'::public.dd_ready_result
      else 'Ready'::public.dd_ready_result
    end,
    blocked_reason = case when wi.status = 'Blocked' then 'One or more prerequisite controls failed. Review the individual failures below.' else null end,
    next_action = case
      when wi.status = 'Blocked' then 'Resolve every failed prerequisite and rerun Candidate Ready Check.'
      when wi.status = 'Query' then 'Verify stale or unavailable source evidence and rerun Candidate Ready Check.'
      when wi.status = 'Ready Check Required' then 'Review the nine readiness controls and complete Candidate Ready Check.'
      else 'Proceed under the controlled pathway.'
    end,
    updated_at = baseline_ts
  from public.work_items wi
  where rc.work_item_id = wi.id
    and rc.organisation_id = org_id;

  return jsonb_build_object(
    'ready_checks', (select count(*) from public.ready_checks where organisation_id = org_id),
    'ready_check_items', (select count(*) from public.ready_check_items where organisation_id = org_id),
    'controls_per_check', 9,
    'synthetic_only', true
  );
end;
$function$;
