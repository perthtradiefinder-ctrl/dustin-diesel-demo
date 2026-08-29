-- RECONSTRUCTED CURRENT-SCHEMA BASELINE — WORKFLOW/AUDIT GUARDS
-- Historical version retained for remote-history alignment.

CREATE OR REPLACE FUNCTION public.dd_audit_requirement_change()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'auth'
AS $function$
begin
  if new.status::text is distinct from old.status::text then
    insert into public.audit_events (
      organisation_id, actor_app_user_id, entity_type, entity_id, action,
      previous_state, new_state, source_system_id, source_record_id, reason
    ) values (
      new.organisation_id, public.dd_current_app_user_id(), 'person_requirements', new.id,
      'requirement_status_change', old.status::text, new.status::text,
      new.source_system_id, new.source_record_id, new.notes
    );
  end if;
  return new;
end;
$function$;

CREATE OR REPLACE FUNCTION public.dd_audit_state_change()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'auth', 'pg_temp'
AS $function$
declare
  transition_reason text := nullif(current_setting('dd.transition_reason', true), '');
begin
  if new.status::text is distinct from old.status::text then
    new.status_changed_at = now();
    insert into public.audit_events (
      organisation_id, actor_app_user_id, entity_type, entity_id, action,
      previous_state, new_state, source_system_id, source_record_id, reason
    ) values (
      new.organisation_id,
      public.dd_current_app_user_id(),
      tg_table_name,
      new.id,
      'status_change',
      old.status::text,
      new.status::text,
      new.source_system_id,
      new.source_record_id,
      coalesce(transition_reason, new.notes)
    );
  end if;
  return new;
end;
$function$;

CREATE OR REPLACE FUNCTION public.dd_default_demo_app_user_site()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare
  v_is_demo boolean;
  v_site_id uuid;
begin
  if new.site_id is null then
    select o.is_demo into v_is_demo
    from public.organisations o
    where o.id = new.organisation_id;

    if coalesce(v_is_demo,false) then
      select s.id into v_site_id
      from public.sites s
      where s.organisation_id = new.organisation_id
      order by case when s.fixture_key = 'site:perth-training' then 0 else 1 end, s.created_at
      limit 1;
      new.site_id := v_site_id;
    end if;
  end if;
  return new;
end;
$function$;

CREATE OR REPLACE FUNCTION public.dd_enforce_assessment_human_outcome()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO 'public', 'auth', 'pg_temp'
AS $function$
declare
  actor_id uuid;
  outcome_changed boolean := false;
begin
  if tg_op = 'INSERT' then
    outcome_changed := new.human_outcome <> 'Pending'
      or new.outcome_entered_by_user_id is not null
      or new.outcome_entered_at is not null;
  else
    outcome_changed := new.human_outcome is distinct from old.human_outcome
      or new.outcome_entered_by_user_id is distinct from old.outcome_entered_by_user_id
      or new.outcome_entered_at is distinct from old.outcome_entered_at
      or new.outcome_note is distinct from old.outcome_note;
  end if;

  if auth.uid() is not null and outcome_changed then
    if not public.dd_can_enter_human_outcome() then
      raise exception 'trainer/assessor human outcome requires authorised Trainer Assessor authority' using errcode = '42501';
    end if;
    actor_id := public.dd_current_app_user_id();
    if new.human_outcome <> 'Pending' then
      if new.outcome_entered_by_user_id is distinct from actor_id then
        raise exception 'human outcome actor must match the authenticated authorised assessor' using errcode = '42501';
      end if;
      if new.outcome_entered_at is null then
        raise exception 'human outcome timestamp is required' using errcode = '23514';
      end if;
    end if;
  end if;
  return new;
end;
$function$;

CREATE OR REPLACE FUNCTION public.dd_enforce_permit_management_approval()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO 'public', 'auth'
AS $function$
declare
  actor_id uuid;
  approval_changed boolean;
begin
  if auth.uid() is null then
    return new;
  end if;

  actor_id := public.dd_current_app_user_id();
  approval_changed :=
    (tg_op = 'INSERT' and (
      new.approval_state in ('Approved','Rejected')
      or new.approved_by_user_id is not null
      or new.management_signoff_state in ('Approved','Rejected')
      or new.management_signed_by_user_id is not null
    ))
    or
    (tg_op = 'UPDATE' and (
      new.approval_state is distinct from old.approval_state
      or new.approved_by_user_id is distinct from old.approved_by_user_id
      or new.approved_at is distinct from old.approved_at
      or new.management_signoff_state is distinct from old.management_signoff_state
      or new.management_signed_by_user_id is distinct from old.management_signed_by_user_id
      or new.management_signed_at is distinct from old.management_signed_at
    ));

  if approval_changed then
    if not public.dd_is_manager() then
      raise exception 'permit approval/sign-off requires Training Manager role' using errcode = '42501';
    end if;
    if new.approval_state in ('Approved','Rejected') and new.approved_by_user_id is distinct from actor_id then
      raise exception 'permit approval actor must match authenticated Training Manager' using errcode = '42501';
    end if;
    if new.management_signoff_state in ('Approved','Rejected') and new.management_signed_by_user_id is distinct from actor_id then
      raise exception 'permit sign-off actor must match authenticated Training Manager' using errcode = '42501';
    end if;
  end if;

  return new;
end;
$function$;

CREATE OR REPLACE FUNCTION public.dd_enforce_ready_check_manager_approval()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO 'public', 'auth'
AS $function$
declare
  actor_id uuid;
begin
  if auth.uid() is null then
    return new;
  end if;

  actor_id := public.dd_current_app_user_id();

  if (tg_op = 'INSERT' and (new.manager_approval_state <> 'Not Required' or new.approved_by_user_id is not null))
     or (tg_op = 'UPDATE' and (
       new.manager_approval_state is distinct from old.manager_approval_state
       or new.approved_by_user_id is distinct from old.approved_by_user_id
       or new.approved_at is distinct from old.approved_at
     )) then
    if not public.dd_is_manager() then
      raise exception 'management approval requires Training Manager role' using errcode = '42501';
    end if;
    if new.manager_approval_state in ('Approved','Rejected') and new.approved_by_user_id is distinct from actor_id then
      raise exception 'management approval actor must match authenticated Training Manager' using errcode = '42501';
    end if;
  end if;

  return new;
end;
$function$;

CREATE OR REPLACE FUNCTION public.dd_enforce_ready_check_result()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO 'public', 'auth', 'pg_temp'
AS $function$
declare
  actor_id uuid;
  failed_count integer;
  incomplete_count integer;
  freshness_count integer;
begin
  if auth.uid() is null then
    return new;
  end if;

  if tg_op = 'UPDATE'
     and new.result is not distinct from old.result
     and new.checked_by_user_id is not distinct from old.checked_by_user_id
     and new.checked_at is not distinct from old.checked_at
     and new.verification_required is not distinct from old.verification_required then
    return new;
  end if;

  if not public.dd_is_training_staff() then
    raise exception 'Candidate Ready Check result may be changed only by an authorised operational role' using errcode = '42501';
  end if;

  actor_id := public.dd_current_app_user_id();

  if new.result in ('Ready','Blocked') then
    if new.checked_by_user_id is distinct from actor_id then
      raise exception 'Ready Check actor must match the authenticated authorised user' using errcode = '42501';
    end if;
    if new.checked_at is null then
      raise exception 'Ready Check timestamp is required' using errcode = '23514';
    end if;
  end if;

  select count(*) into failed_count
  from public.ready_check_items rci
  where rci.ready_check_id = new.id and rci.is_required and rci.is_met = false;

  select count(*) into incomplete_count
  from public.ready_check_items rci
  where rci.ready_check_id = new.id and rci.is_required and rci.is_met is distinct from true;

  select count(*) into freshness_count
  from public.ready_check_items rci
  where rci.ready_check_id = new.id
    and rci.is_required
    and (
      rci.sync_state in ('Pending','Stale','Failed','Query')
      or (rci.source_system_id is not null and rci.sync_state <> 'Manual'
          and (rci.source_timestamp is null or rci.last_sync_at is null))
    );

  if new.result = 'Ready' then
    if incomplete_count > 0 or freshness_count > 0 or new.verification_required then
      raise exception 'Ready cannot be recorded while a required control is incomplete, stale, failed, pending or unverifiable' using errcode = '23514';
    end if;
  elsif new.result = 'Blocked' then
    if failed_count = 0 then
      raise exception 'Blocked requires at least one failed required prerequisite control' using errcode = '23514';
    end if;
  end if;

  return new;
end;
$function$;

CREATE OR REPLACE FUNCTION public.dd_enforce_training_request_approval()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO 'public', 'auth'
AS $function$
declare
  actor_id uuid;
begin
  if auth.uid() is null then
    return new;
  end if;

  actor_id := public.dd_current_app_user_id();

  if (tg_op = 'INSERT' and (new.approval_state in ('Approved','Rejected') or new.approved_by_user_id is not null))
     or (tg_op = 'UPDATE' and (
       new.approval_state is distinct from old.approval_state
       or new.approved_by_user_id is distinct from old.approved_by_user_id
       or new.approved_at is distinct from old.approved_at
     )) then
    if not public.dd_is_manager() then
      raise exception 'training request approval requires Training Manager role' using errcode = '42501';
    end if;
    if new.approval_state in ('Approved','Rejected') and new.approved_by_user_id is distinct from actor_id then
      raise exception 'training request approval actor must match authenticated Training Manager' using errcode = '42501';
    end if;
  end if;

  return new;
end;
$function$;

CREATE OR REPLACE FUNCTION public.dd_enforce_work_item_transition()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO 'public', 'auth', 'pg_temp'
AS $function$
declare
  actor_id uuid;
  actor_role public.dd_app_role;
  transition_allowed boolean := false;
  rc public.ready_checks%rowtype;
  failed_count integer := 0;
  incomplete_count integer := 0;
  freshness_count integer := 0;
  missing_signature_count integer := 0;
  incomplete_evidence_count integer := 0;
  closeout public.closeout_items%rowtype;
  v_run_id uuid;
  v_requires_outcome boolean := false;
  v_outcome_count integer := 0;
  v_permit public.training_permits%rowtype;
begin
  if new.status is not distinct from old.status then
    return new;
  end if;

  actor_id := public.dd_current_app_user_id();
  if actor_id is not null then
    select app_role into actor_role from public.app_users where id = actor_id and is_active;
    if actor_role not in ('trainer_assessor','training_admin','demo_admin') then
      raise exception 'Role is not permitted to transition operational training work' using errcode = '42501';
    end if;
  end if;

  transition_allowed := case old.status
    when 'Planned' then new.status in ('Ready Check Required','Query')
    when 'Ready Check Required' then new.status in ('Ready','Blocked','Query')
    when 'Ready' then new.status in ('In Progress','Query')
    when 'Blocked' then new.status in ('Ready Check Required','Query')
    when 'Query' then new.status = 'Ready Check Required'
    when 'In Progress' then new.status in ('Delivered','Query')
    when 'Delivered' then new.status in ('Paperwork Check Required','Query')
    when 'Paperwork Check Required' then new.status in ('Ready to File','Query')
    when 'Ready to File' then new.status in ('Filed or Sent','Query')
    when 'Filed or Sent' then new.status in ('Closed','Query')
    else false
  end;

  if not transition_allowed then
    raise exception 'Transition from % to % is not permitted by the controlled workflow', old.status, new.status using errcode = '23514';
  end if;

  if new.status in ('Ready','Blocked','In Progress') then
    select * into rc from public.ready_checks where work_item_id = old.id;
    if not found then
      raise exception 'Candidate Ready Check is required before readiness or progression' using errcode = '23514';
    end if;

    select count(*) into failed_count
    from public.ready_check_items rci
    where rci.ready_check_id = rc.id and rci.is_required and rci.is_met = false;

    select count(*) into incomplete_count
    from public.ready_check_items rci
    where rci.ready_check_id = rc.id and rci.is_required and rci.is_met is distinct from true;

    select count(*) into freshness_count
    from public.ready_check_items rci
    where rci.ready_check_id = rc.id
      and rci.is_required
      and (
        rci.sync_state in ('Pending','Stale','Failed','Query')
        or (rci.source_system_id is not null and rci.sync_state <> 'Manual'
            and (rci.source_timestamp is null or rci.last_sync_at is null))
      );

    if new.status = 'Ready' then
      if rc.result <> 'Ready' or rc.verification_required or incomplete_count > 0 or freshness_count > 0 then
        raise exception 'Ready requires a valid Ready Check with all required controls passed and current' using errcode = '23514';
      end if;
    elsif new.status = 'Blocked' then
      if rc.result <> 'Blocked' or failed_count = 0 then
        raise exception 'Blocked requires a Ready Check with a failed required prerequisite' using errcode = '23514';
      end if;
    elsif new.status = 'In Progress' then
      if old.status <> 'Ready' or rc.result <> 'Ready' or rc.verification_required or incomplete_count > 0 or freshness_count > 0 then
        raise exception 'In Progress requires a current valid Ready outcome immediately beforehand' using errcode = '23514';
      end if;
    end if;
  end if;

  if new.status = 'Delivered' then
    select prun.id, pd.requires_human_outcome
      into v_run_id, v_requires_outcome
    from public.pathway_runs prun
    join public.pathway_definitions pd on pd.id = prun.pathway_definition_id
    where prun.work_item_id = old.id;

    if v_run_id is not null and v_requires_outcome then
      select count(*) into v_outcome_count
      from public.human_outcomes ho
      where ho.pathway_run_id = v_run_id and ho.is_current and ho.outcome <> 'Pending';
      if v_outcome_count = 0 then
        raise exception 'Delivery requires an explicit authorised human outcome; administrative completion cannot decide competency' using errcode = '23514';
      end if;
    end if;
  end if;

  if new.status = 'Ready to File' then
    select * into closeout from public.closeout_items where work_item_id = old.id;
    if not found or not closeout.signatures_complete or not closeout.fields_checked or not closeout.attachments_complete then
      raise exception 'Ready to File requires the configured paperwork, signature and attachment checks to pass' using errcode = '23514';
    end if;

    select count(*) into missing_signature_count
    from public.assessment_signatures s
    join public.assessments a on a.id = s.assessment_id
    where a.work_item_id = old.id and s.is_required and s.signed_at is null;

    select count(*) into incomplete_evidence_count
    from public.evidence_items e
    where e.work_item_id = old.id and e.is_required and not e.is_complete;

    if missing_signature_count > 0 or incomplete_evidence_count > 0 then
      raise exception 'Ready to File is blocked by missing required signatures or evidence' using errcode = '23514';
    end if;
  end if;

  if new.status = 'Filed or Sent' then
    select * into closeout from public.closeout_items where work_item_id = old.id;
    if new.filed_or_sent_at is null
       or coalesce(nullif(btrim(new.destination),''), nullif(btrim(closeout.destination),'')) is null then
      raise exception 'Filed or Sent requires an explicit filing/submission timestamp and destination' using errcode = '23514';
    end if;
  end if;

  if new.status = 'Closed' then
    select * into closeout from public.closeout_items where work_item_id = old.id;
    if old.filed_or_sent_at is null and (not found or closeout.filed_or_sent_at is null) then
      raise exception 'Closed requires a completed Filed or Sent record' using errcode = '23514';
    end if;

    if old.pathway_type = 'Training Permit' then
      select * into v_permit from public.training_permits where work_item_id = old.id;
      if not found or v_permit.management_signoff_state <> 'Approved' then
        raise exception 'Training Permit cannot close until controlled management sign-off is Approved' using errcode = '23514';
      end if;
    end if;
  end if;

  return new;
end;
$function$;

CREATE OR REPLACE FUNCTION public.dd_flag_outcome_evidence_inconsistency()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare affected_work_item uuid; reason_text text;begin
  affected_work_item:=coalesce(new.work_item_id,old.work_item_id);
  if tg_op='DELETE' then
    if old.is_required and old.is_complete then reason_text:='Previously referenced evidence was removed: '||old.evidence_type; else return old; end if;
  elsif old.is_complete and (new.is_complete=false or (old.evidence_reference is not null and new.evidence_reference is null)) then
    reason_text:='Previously complete evidence became inconsistent: '||old.evidence_type;
  else return new; end if;
  update public.human_outcomes set inconsistency_flag=true,inconsistency_reason=reason_text,flagged_at=now() where work_item_id=affected_work_item and is_current and not inconsistency_flag;
  return coalesce(new,old);
end;$function$;

CREATE OR REPLACE FUNCTION public.dd_limit_manager_ready_check_update()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO 'public', 'auth', 'pg_temp'
AS $function$
begin
  if auth.uid() is not null and public.dd_is_manager() and not public.dd_is_training_staff() then
    if (to_jsonb(new) - array['manager_approval_state','approved_by_user_id','approved_at','updated_at'])
       is distinct from
       (to_jsonb(old) - array['manager_approval_state','approved_by_user_id','approved_at','updated_at']) then
      raise exception 'Manager / Approver may change only configured approval fields on Ready Checks' using errcode = '42501';
    end if;
  end if;
  return new;
end;
$function$;
