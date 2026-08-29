-- RECONSTRUCTED CURRENT-SCHEMA BASELINE — OPERATIONAL SERVICE FUNCTIONS
-- Historical version retained for remote-history alignment.

CREATE OR REPLACE FUNCTION public.dd_complete_field_interaction(p_pathway_run_id uuid, p_actor_app_user_id uuid, p_interaction_date date, p_evidence_reference text, p_participant_signature_reference text, p_comment text DEFAULT NULL::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare r public.pathway_runs%rowtype;pd public.pathway_definitions%rowtype;wi public.work_items%rowtype;a public.app_users%rowtype;new_id uuid:=gen_random_uuid();pk text;cnt integer;begin
 select * into r from public.pathway_runs where id=p_pathway_run_id;if not found then raise exception 'Pathway run not found' using errcode='P0002';end if;select * into pd from public.pathway_definitions where id=r.pathway_definition_id;if pd.pathway_type<>'Field Interaction' then raise exception 'Field Interaction pathway required' using errcode='23514';end if;select * into wi from public.work_items where id=r.work_item_id;
 select * into a from public.app_users where id=p_actor_app_user_id and is_active;if not found or a.organisation_id<>r.organisation_id or a.app_role not in ('trainer_assessor','training_admin','training_manager') then raise exception 'Authorised training staff actor required' using errcode='42501';end if;if coalesce(btrim(p_participant_signature_reference),'')='' then raise exception 'Participant signature reference is required' using errcode='23514';end if;
 pk:=to_char(p_interaction_date,'YYYY-MM');insert into public.field_interactions(id,organisation_id,pathway_run_id,person_id,interaction_date,period_key,form_state,evidence_reference,participant_signature_reference,submitted_at,recorded_by_user_id) values(new_id,r.organisation_id,r.id,wi.person_id,p_interaction_date,pk,'Complete',p_evidence_reference,p_participant_signature_reference,now(),a.id);
 update public.pathway_step_records psr set step_state='Complete',completed_by_user_id=a.id,completed_at=now(),evidence_reference=coalesce(p_evidence_reference,psr.evidence_reference),notes=coalesce(p_comment,psr.notes),updated_at=now() from public.pathway_step_definitions psd where psr.step_definition_id=psd.id and psr.pathway_run_id=r.id and psd.step_key in ('form','evidence','participant_signature','submission');
 select completed_count into cnt from public.v_field_interaction_counts where person_id=wi.person_id and period_key=pk;insert into public.audit_events(organisation_id,actor_app_user_id,entity_type,entity_id,action,new_state,evidence_reference,reason) values(r.organisation_id,a.id,'field_interactions',new_id,'complete_field_interaction','Complete',p_evidence_reference,p_comment);return jsonb_build_object('field_interaction_id',new_id,'period_key',pk,'completed_count',coalesce(cnt,1),'participant_signature_recorded',true);end;$function$;

CREATE OR REPLACE FUNCTION public.dd_complete_pathway_step(p_pathway_run_id uuid, p_step_key text, p_actor_app_user_id uuid, p_notes text DEFAULT NULL::text, p_evidence_reference text DEFAULT NULL::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare r public.pathway_runs%rowtype;a public.app_users%rowtype;s public.pathway_step_records%rowtype;v_step_name text;begin
 select * into r from public.pathway_runs where id=p_pathway_run_id;if not found then raise exception 'Pathway run not found' using errcode='P0002';end if;
 select * into a from public.app_users where id=p_actor_app_user_id and is_active;if not found or a.organisation_id<>r.organisation_id or a.app_role not in ('trainer_assessor','training_admin','training_manager') then raise exception 'Authorised training staff actor required' using errcode='42501';end if;
 select psr.* into s from public.pathway_step_records psr join public.pathway_step_definitions psd on psd.id=psr.step_definition_id where psr.pathway_run_id=r.id and psd.step_key=p_step_key for update of psr;if not found then raise exception 'Configured pathway step not found' using errcode='P0002';end if;
 select step_name into v_step_name from public.pathway_step_definitions where id=s.step_definition_id;
 update public.pathway_step_records set step_state='Complete',completed_by_user_id=a.id,completed_at=now(),notes=coalesce(p_notes,notes),evidence_reference=coalesce(p_evidence_reference,evidence_reference),updated_at=now() where id=s.id;
 insert into public.audit_events(organisation_id,actor_app_user_id,entity_type,entity_id,action,previous_state,new_state,evidence_reference,reason) values(r.organisation_id,a.id,'pathway_step_records',s.id,'complete_pathway_step',s.step_state::text,'Complete',p_evidence_reference,coalesce(p_notes,v_step_name));
 return jsonb_build_object('pathway_run_id',r.id,'step_key',p_step_key,'step_name',v_step_name,'state','Complete','actor',a.display_name);end;$function$;

CREATE OR REPLACE FUNCTION public.dd_create_development_action(p_pathway_run_id uuid, p_actor_app_user_id uuid, p_action_text text, p_notes text DEFAULT NULL::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare r public.pathway_runs%rowtype;pd public.pathway_definitions%rowtype;a public.app_users%rowtype;new_id uuid:=gen_random_uuid();begin
 if coalesce(btrim(p_action_text),'')='' then raise exception 'Development action text is required' using errcode='23514';end if;select * into r from public.pathway_runs where id=p_pathway_run_id;if not found then raise exception 'Pathway run not found' using errcode='P0002';end if;select * into pd from public.pathway_definitions where id=r.pathway_definition_id;if pd.pathway_type<>'Operator Proficiency' then raise exception 'Development actions in this stage belong to Operator Proficiency pathways' using errcode='23514';end if;
 select * into a from public.app_users where id=p_actor_app_user_id and is_active;if not found or a.organisation_id<>r.organisation_id or a.app_role<>'trainer_assessor' then raise exception 'Trainer Assessor actor required' using errcode='42501';end if;
 insert into public.development_actions(id,organisation_id,pathway_run_id,action_text,created_by_user_id,notes) values(new_id,r.organisation_id,r.id,p_action_text,a.id,p_notes);update public.proficiency_reviews set development_plan_required=true,updated_at=now() where pathway_run_id=r.id;
 insert into public.audit_events(organisation_id,actor_app_user_id,entity_type,entity_id,action,new_state,reason) values(r.organisation_id,a.id,'development_actions',new_id,'create_development_action','Open',p_action_text);return jsonb_build_object('development_action_id',new_id,'pathway_run_id',r.id,'status','Open','threshold_used',false);end;$function$;

CREATE OR REPLACE FUNCTION public.dd_evaluate_ready_check(p_work_item_id uuid, p_actor_app_user_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare
  wi public.work_items%rowtype;
  rc public.ready_checks%rowtype;
  actor public.app_users%rowtype;
  failed_count integer;
  unknown_count integer;
  freshness_count integer;
  target_status public.dd_workflow_status;
  target_result public.dd_ready_result;
  reason_text text;
begin
  select * into wi from public.work_items where id = p_work_item_id for update;
  if not found then raise exception 'Work item not found' using errcode = 'P0002'; end if;

  select * into actor from public.app_users where id = p_actor_app_user_id and is_active;
  if not found or actor.organisation_id <> wi.organisation_id then
    raise exception 'Valid same-organisation actor is required' using errcode = '42501';
  end if;
  if actor.app_role not in ('trainer_assessor','training_admin','training_manager') then
    raise exception 'Role is not permitted to evaluate Candidate Ready Check' using errcode = '42501';
  end if;

  select * into rc from public.ready_checks where work_item_id = wi.id for update;
  if not found then raise exception 'Candidate Ready Check is required before progression' using errcode = '23514'; end if;

  select count(*) into failed_count from public.ready_check_items
  where ready_check_id = rc.id and is_required and is_met = false;
  select count(*) into unknown_count from public.ready_check_items
  where ready_check_id = rc.id and is_required and is_met is null;
  select count(*) into freshness_count from public.ready_check_items rci
  where rci.ready_check_id = rc.id and rci.is_required and (
    rci.sync_state in ('Pending','Stale','Failed','Query') or
    (rci.source_system_id is not null and rci.sync_state <> 'Manual' and (rci.source_timestamp is null or rci.last_sync_at is null))
  );

  if failed_count > 0 then
    target_status := 'Blocked'; target_result := 'Blocked';
    reason_text := failed_count || ' required prerequisite control(s) failed.';
  elsif unknown_count > 0 or freshness_count > 0 then
    target_status := 'Query'; target_result := 'Pending';
    reason_text := 'Verification required: ' || (unknown_count + freshness_count) || ' readiness control(s) are incomplete, stale, failed, pending or unavailable.';
  else
    target_status := 'Ready'; target_result := 'Ready';
    reason_text := 'All required readiness controls passed with acceptable source freshness.';
  end if;

  update public.ready_checks
  set result = target_result,
      checked_by_user_id = actor.id,
      checked_at = now(),
      blocked_reason = case when target_status = 'Blocked' then reason_text else null end,
      verification_required = (target_status = 'Query'),
      verification_reason = case when target_status = 'Query' then reason_text else null end,
      next_action = case
        when target_status = 'Blocked' then 'Resolve every failed prerequisite and rerun Candidate Ready Check.'
        when target_status = 'Query' then 'Verify source evidence and rerun Candidate Ready Check.'
        else 'Candidate is Ready. Start is now permitted.'
      end
  where id = rc.id;

  perform public.dd_transition_work_item(wi.id, target_status, actor.id, reason_text);

  return jsonb_build_object('work_item_id', wi.id, 'ready_check_id', rc.id, 'status', target_status, 'result', target_result,
    'failed_controls', failed_count, 'unknown_controls', unknown_count, 'freshness_issues', freshness_count,
    'verification_required', target_status = 'Query', 'message', reason_text);
end;
$function$;

CREATE OR REPLACE FUNCTION public.dd_log_permit_hours(p_training_permit_id uuid, p_actor_app_user_id uuid, p_activity_date date, p_hours numeric, p_equipment_or_task text, p_workplace_trainer_display text, p_comment text DEFAULT NULL::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare tp public.training_permits%rowtype;a public.app_users%rowtype;new_id uuid:=gen_random_uuid();total numeric;begin
 if p_hours<0 then raise exception 'Permit hours cannot be negative' using errcode='23514';end if;if p_hours=0 then raise exception 'Permit hour entry must be greater than zero' using errcode='23514';end if;select * into tp from public.training_permits where id=p_training_permit_id;if not found then raise exception 'Training Permit not found' using errcode='P0002';end if;
 select * into a from public.app_users where id=p_actor_app_user_id and is_active;if not found or a.organisation_id<>tp.organisation_id or a.app_role not in ('trainer_assessor','training_admin','training_manager','supervisor') then raise exception 'Authorised permit-hour recorder required' using errcode='42501';end if;
 insert into public.permit_hours(id,organisation_id,training_permit_id,activity_date,hours,recorded_by_user_id,notes,equipment_or_task,workplace_trainer_display) values(new_id,tp.organisation_id,tp.id,p_activity_date,p_hours,a.id,p_comment,p_equipment_or_task,p_workplace_trainer_display);select coalesce(sum(hours),0) into total from public.permit_hours where training_permit_id=tp.id;
 insert into public.audit_events(organisation_id,actor_app_user_id,entity_type,entity_id,action,new_state,reason) values(tp.organisation_id,a.id,'permit_hours',new_id,'log_permit_hours',p_hours::text||' hours',p_comment);return jsonb_build_object('permit_hour_id',new_id,'training_permit_id',tp.id,'hours',p_hours,'cumulative_hours',total,'universal_target_used',false);end;$function$;

CREATE OR REPLACE FUNCTION public.dd_record_external_training_approval(p_training_request_id uuid, p_actor_app_user_id uuid, p_level text, p_state dd_approval_state)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare tr public.training_requests%rowtype;a public.app_users%rowtype;begin
 select * into tr from public.training_requests where id=p_training_request_id for update;if not found then raise exception 'External Training Request not found' using errcode='P0002';end if;select * into a from public.app_users where id=p_actor_app_user_id and is_active;if not found or a.organisation_id<>tr.organisation_id then raise exception 'Valid same-organisation actor required' using errcode='42501';end if;
 if p_level='supervisor' then if a.app_role not in ('supervisor','training_manager') then raise exception 'Supervisor approval requires Supervisor or Training Manager role' using errcode='42501';end if;update public.training_requests set supervisor_approval_state=p_state,supervisor_approved_by_user_id=a.id,supervisor_approved_at=now(),updated_at=now() where id=tr.id;
 elsif p_level='manager' then if a.app_role<>'training_manager' then raise exception 'Manager approval requires Training Manager role' using errcode='42501';end if;update public.training_requests set manager_approval_state=p_state,manager_approved_by_user_id=a.id,manager_approved_at=now(),approval_state=p_state,approved_by_user_id=a.id,approved_at=now(),updated_at=now() where id=tr.id;
 else raise exception 'Approval level must be supervisor or manager' using errcode='23514';end if;return jsonb_build_object('training_request_id',tr.id,'approval_level',p_level,'state',p_state,'actor',a.display_name);end;$function$;

CREATE OR REPLACE FUNCTION public.dd_record_human_outcome(p_pathway_run_id uuid, p_actor_app_user_id uuid, p_outcome dd_human_outcome, p_note text, p_evidence_reference text DEFAULT NULL::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare r public.pathway_runs%rowtype;wi public.work_items%rowtype;pd public.pathway_definitions%rowtype;a public.app_users%rowtype;old_outcome public.human_outcomes%rowtype;new_id uuid:=gen_random_uuid();begin
 if p_outcome='Pending' then raise exception 'A professional outcome must be explicitly selected' using errcode='23514';end if;
 select * into r from public.pathway_runs where id=p_pathway_run_id;if not found then raise exception 'Pathway run not found' using errcode='P0002';end if;select * into wi from public.work_items where id=r.work_item_id;select * into pd from public.pathway_definitions where id=r.pathway_definition_id;
 if not pd.requires_human_outcome then raise exception 'This pathway does not require a competency/professional outcome' using errcode='23514';end if;
 select * into a from public.app_users where id=p_actor_app_user_id and is_active;if not found or a.organisation_id<>r.organisation_id or a.app_role<>'trainer_assessor' then raise exception 'Human outcome requires an authorised Trainer Assessor' using errcode='42501';end if;
 select * into old_outcome from public.human_outcomes where pathway_run_id=r.id and is_current for update;update public.human_outcomes set is_current=false where pathway_run_id=r.id and is_current;
 insert into public.human_outcomes(id,organisation_id,pathway_run_id,work_item_id,outcome,actor_app_user_id,recorded_at,outcome_note,evidence_reference,is_current) values(new_id,r.organisation_id,r.id,wi.id,p_outcome,a.id,now(),p_note,p_evidence_reference,true);
 update public.assessments set human_outcome=p_outcome,outcome_entered_by_user_id=a.id,outcome_entered_at=now(),outcome_note=p_note,updated_at=now() where work_item_id=wi.id;
 insert into public.audit_events(organisation_id,actor_app_user_id,entity_type,entity_id,action,previous_state,new_state,evidence_reference,reason) values(r.organisation_id,a.id,'human_outcomes',new_id,'record_human_outcome',case when old_outcome.id is null then null else old_outcome.outcome::text end,p_outcome::text,p_evidence_reference,p_note);
 return jsonb_build_object('human_outcome_id',new_id,'pathway_run_id',r.id,'work_item_id',wi.id,'outcome',p_outcome,'actor',a.display_name,'administrative_status_unchanged',wi.status);end;$function$;

CREATE OR REPLACE FUNCTION public.dd_record_sme_control(p_pathway_run_id uuid, p_actor_app_user_id uuid, p_sme_display_name text, p_sme_role text, p_requirement_verified boolean, p_evidence_reference text, p_sme_approval_state dd_approval_state, p_management_approval_state dd_approval_state DEFAULT 'Pending'::dd_approval_state)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare r public.pathway_runs%rowtype;pd public.pathway_definitions%rowtype;a public.app_users%rowtype;cur public.sme_pathway_controls%rowtype;begin
 select * into r from public.pathway_runs where id=p_pathway_run_id;if not found then raise exception 'Pathway run not found' using errcode='P0002';end if;select * into pd from public.pathway_definitions where id=r.pathway_definition_id;if pd.pathway_type<>'SME-supported VOC' then raise exception 'SME-supported VOC pathway required' using errcode='23514';end if;
 select * into a from public.app_users where id=p_actor_app_user_id and is_active;if not found or a.organisation_id<>r.organisation_id then raise exception 'Valid same-organisation actor required' using errcode='42501';end if;select * into cur from public.sme_pathway_controls where pathway_run_id=r.id for update;
 if p_management_approval_state is distinct from cur.management_approval_state and p_management_approval_state in ('Approved','Rejected') and a.app_role<>'training_manager' then raise exception 'Management approval requires Training Manager role' using errcode='42501';end if;if a.app_role not in ('trainer_assessor','training_manager') then raise exception 'SME controls require Trainer Assessor or Training Manager' using errcode='42501';end if;
 update public.sme_pathway_controls set sme_display_name=p_sme_display_name,sme_role=p_sme_role,sme_requirement_verified=p_requirement_verified,sme_evidence_reference=p_evidence_reference,sme_approval_state=p_sme_approval_state,management_approval_state=p_management_approval_state,management_approved_by_user_id=case when p_management_approval_state in ('Approved','Rejected') then a.id else management_approved_by_user_id end,management_approved_at=case when p_management_approval_state in ('Approved','Rejected') then now() else management_approved_at end,next_action=case when not p_requirement_verified then 'Verify SME requirement.' when p_sme_approval_state<>'Approved' then 'Capture SME approval/evidence.' when p_management_approval_state='Pending' then 'Management approval remains required.' else 'Continue normal evidence, signatures and human outcome controls.' end,updated_at=now() where pathway_run_id=r.id;
 return jsonb_build_object('pathway_run_id',r.id,'sme_requirement_verified',p_requirement_verified,'sme_approval_state',p_sme_approval_state,'management_approval_state',p_management_approval_state,'management_control_explicit',true);end;$function$;

CREATE OR REPLACE FUNCTION public.dd_remove_evidence_item(p_evidence_item_id uuid, p_actor_app_user_id uuid, p_reason text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare
  ev public.evidence_items%rowtype;
  actor public.app_users%rowtype;
  before_outcome public.human_outcomes%rowtype;
  after_outcome public.human_outcomes%rowtype;
begin
  if coalesce(btrim(p_reason), '') = '' then
    raise exception 'Evidence removal requires a recorded reason' using errcode='23514';
  end if;

  select * into ev from public.evidence_items where id=p_evidence_item_id for update;
  if not found then raise exception 'Evidence item not found' using errcode='P0002'; end if;

  select * into actor from public.app_users where id=p_actor_app_user_id and is_active;
  if not found or actor.organisation_id<>ev.organisation_id or actor.app_role not in ('trainer_assessor','training_admin','training_manager') then
    raise exception 'Authorised training staff actor required' using errcode='42501';
  end if;

  select * into before_outcome
  from public.human_outcomes
  where work_item_id=ev.work_item_id and is_current
  limit 1;

  delete from public.evidence_items where id=ev.id;

  select * into after_outcome
  from public.human_outcomes
  where work_item_id=ev.work_item_id and is_current
  limit 1;

  insert into public.audit_events(
    organisation_id, actor_app_user_id, entity_type, entity_id, action,
    previous_state, new_state, evidence_reference, reason
  ) values (
    ev.organisation_id, actor.id, 'evidence_items', ev.id, 'remove_evidence_item',
    case when ev.is_complete then 'Complete' else 'Incomplete' end,
    'Removed', ev.evidence_reference, p_reason
  );

  return jsonb_build_object(
    'evidence_item_id', ev.id,
    'work_item_id', ev.work_item_id,
    'removed', true,
    'human_outcome_id', after_outcome.id,
    'human_outcome_before', before_outcome.outcome,
    'human_outcome_after', after_outcome.outcome,
    'human_outcome_unchanged', before_outcome.id is null or (after_outcome.id=before_outcome.id and after_outcome.outcome=before_outcome.outcome),
    'inconsistency_flag', coalesce(after_outcome.inconsistency_flag,false),
    'inconsistency_reason', after_outcome.inconsistency_reason
  );
end;
$function$;

CREATE OR REPLACE FUNCTION public.dd_transition_work_item(p_work_item_id uuid, p_target_status dd_workflow_status, p_actor_app_user_id uuid, p_reason text DEFAULT NULL::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare wi public.work_items%rowtype;actor public.app_users%rowtype;rc public.ready_checks%rowtype;incomplete_count integer;freshness_count integer;transition_allowed boolean:=false;v_run_id uuid;v_requires_outcome boolean:=false;v_outcome_count integer:=0;v_sme public.sme_pathway_controls%rowtype;v_field_count integer:=0;v_permit public.training_permits%rowtype;begin
 select * into wi from public.work_items where id=p_work_item_id for update;if not found then raise exception 'Work item not found' using errcode='P0002';end if;
 select * into actor from public.app_users where id=p_actor_app_user_id and is_active;if not found or actor.organisation_id<>wi.organisation_id then raise exception 'Valid same-organisation actor is required' using errcode='42501';end if;if actor.app_role not in ('trainer_assessor','training_admin','training_manager') then raise exception 'Role is not permitted to transition training work' using errcode='42501';end if;
 if wi.status=p_target_status then return jsonb_build_object('work_item_id',wi.id,'status',wi.status,'changed',false);end if;
 if wi.status='Blocked' and p_target_status='In Progress' then raise exception 'Blocked work cannot move to In Progress. Resolve failed prerequisites and rerun Candidate Ready Check.' using errcode='23514';end if;
 if wi.status='Delivered' and p_target_status='Closed' then raise exception 'Delivered cannot jump directly to Closed. Paperwork Check and filing controls must be completed.' using errcode='23514';end if;
 if wi.status='Ready to File' and p_target_status='Closed' then raise exception 'Ready to File cannot become Closed before Filed or Sent.' using errcode='23514';end if;
 if wi.status='Query' and coalesce(btrim(p_reason),'')='' then raise exception 'Query requires a recorded resolution or verification reason before normal progression.' using errcode='23514';end if;
 if p_target_status='In Progress' then
  if wi.status<>'Ready' then raise exception 'Only Ready work can start In Progress.' using errcode='23514';end if;select * into rc from public.ready_checks where work_item_id=wi.id;if not found or rc.result<>'Ready' or rc.verification_required then raise exception 'Candidate Ready Check is not fully Ready.' using errcode='23514';end if;
  select count(*) into incomplete_count from public.ready_check_items rci where rci.ready_check_id=rc.id and rci.is_required and rci.is_met is distinct from true;select count(*) into freshness_count from public.ready_check_items rci where rci.ready_check_id=rc.id and rci.is_required and (rci.sync_state in ('Pending','Stale','Failed','Query') or (rci.source_system_id is not null and rci.sync_state<>'Manual' and (rci.source_timestamp is null or rci.last_sync_at is null)));
  if incomplete_count>0 then raise exception 'Candidate Ready Check contains incomplete required controls.' using errcode='23514';end if;if freshness_count>0 then raise exception 'Candidate Ready Check contains stale, failed, pending or unverifiable source evidence.' using errcode='23514';end if;
 end if;
 select prun.id,pd.requires_human_outcome into v_run_id,v_requires_outcome from public.pathway_runs prun join public.pathway_definitions pd on pd.id=prun.pathway_definition_id where prun.work_item_id=wi.id;
 if p_target_status='Delivered' and v_run_id is not null then
  if v_requires_outcome then select count(*) into v_outcome_count from public.human_outcomes where pathway_run_id=v_run_id and is_current and outcome<>'Pending';if v_outcome_count=0 then raise exception 'Delivery requires an explicit authorised human outcome. Administrative completion cannot decide competency.' using errcode='23514';end if;end if;
  if wi.pathway_type='SME-supported VOC' then select * into v_sme from public.sme_pathway_controls where pathway_run_id=v_run_id;if not found or not v_sme.sme_requirement_verified or v_sme.sme_approval_state<>'Approved' or v_sme.management_approval_state not in ('Approved','Not Required') then raise exception 'SME-supported delivery requires explicit SME and configured management controls.' using errcode='23514';end if;end if;
  if wi.pathway_type='Field Interaction' then select count(*) into v_field_count from public.field_interactions where pathway_run_id=v_run_id and form_state='Complete';if v_field_count=0 then raise exception 'Field Interaction delivery requires a completed field interaction record and participant signature.' using errcode='23514';end if;end if;
 end if;
 if p_target_status='Closed' and wi.pathway_type='Training Permit' then select * into v_permit from public.training_permits where work_item_id=wi.id;if not found or v_permit.management_signoff_state<>'Approved' then raise exception 'Training Permit cannot close until controlled management sign-off is Approved.' using errcode='23514';end if;end if;
 transition_allowed:=case wi.status when 'Planned' then p_target_status in ('Ready Check Required','Ready','Blocked','Query') when 'Ready Check Required' then p_target_status in ('Ready','Blocked','Query') when 'Ready' then p_target_status in ('In Progress','Query','Blocked') when 'Blocked' then p_target_status in ('Ready Check Required','Ready','Query') when 'Query' then p_target_status in ('Ready Check Required','Ready','Blocked') when 'In Progress' then p_target_status in ('Delivered','Query') when 'Delivered' then p_target_status in ('Paperwork Check Required','Query') when 'Paperwork Check Required' then p_target_status in ('Ready to File','Query') when 'Ready to File' then p_target_status in ('Filed or Sent','Query') when 'Filed or Sent' then p_target_status in ('Closed','Query') else false end;
 if not transition_allowed then raise exception 'Transition from % to % is not permitted',wi.status,p_target_status using errcode='23514';end if;
 perform set_config('dd.actor_app_user_id',actor.id::text,true);perform set_config('dd.transition_reason',coalesce(p_reason,''),true);
 update public.work_items set status=p_target_status,ready_check_at=case when p_target_status in ('Ready','Blocked','Query') then coalesce(ready_check_at,now()) else ready_check_at end,delivered_at=case when p_target_status='Delivered' then coalesce(delivered_at,now()) else delivered_at end,paperwork_checked_at=case when p_target_status='Ready to File' then coalesce(paperwork_checked_at,now()) else paperwork_checked_at end,filed_or_sent_at=case when p_target_status='Filed or Sent' then coalesce(filed_or_sent_at,now()) else filed_or_sent_at end,closed_at=case when p_target_status='Closed' then coalesce(closed_at,now()) else closed_at end where id=wi.id;
 return jsonb_build_object('work_item_id',wi.id,'previous_status',wi.status,'status',p_target_status,'changed',true,'actor',actor.display_name);end;$function$;

CREATE OR REPLACE FUNCTION public.dd_update_external_training_request(p_training_request_id uuid, p_actor_app_user_id uuid, p_provider_name text, p_provider_status text, p_processing_state text, p_start_date date, p_end_date date, p_logistics_note text, p_evidence_received boolean DEFAULT false)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare tr public.training_requests%rowtype;a public.app_users%rowtype;begin
 select * into tr from public.training_requests where id=p_training_request_id;if not found then raise exception 'External Training Request not found' using errcode='P0002';end if;select * into a from public.app_users where id=p_actor_app_user_id and is_active;if not found or a.organisation_id<>tr.organisation_id or a.app_role not in ('trainer_assessor','training_admin','training_manager','supervisor') then raise exception 'Authorised request actor required' using errcode='42501';end if;
 update public.training_requests set provider_name=coalesce(p_provider_name,provider_name),provider_status=p_provider_status,processing_state=p_processing_state,scheduled_start_date=p_start_date,scheduled_end_date=p_end_date,logistics_note=p_logistics_note,evidence_received_at=case when p_evidence_received then coalesce(evidence_received_at,now()) else evidence_received_at end,next_action=case p_processing_state when 'Requested' then 'Obtain supervisor and manager approvals.' when 'Approval Pending' then 'Complete approval chain.' when 'Approved' then 'Book approved external training.' when 'Booking' then 'Confirm provider booking and logistics.' when 'Booked' then 'Attend scheduled external training.' when 'Attended' then 'Receive provider evidence.' when 'Evidence Received' then 'Process evidence against the candidate requirement.' when 'Processing' then 'Complete controlled processing and close-out.' when 'Resolved' then 'Proceed to normal paperwork close-out.' else 'Resolve request query.' end,updated_at=now() where id=tr.id;
 insert into public.audit_events(organisation_id,actor_app_user_id,entity_type,entity_id,action,previous_state,new_state,reason) values(tr.organisation_id,a.id,'training_requests',tr.id,'progress_external_training_request',tr.processing_state,p_processing_state,p_logistics_note);return jsonb_build_object('training_request_id',tr.id,'processing_state',p_processing_state,'provider_status',p_provider_status,'evidence_received',p_evidence_received);end;$function$;

CREATE OR REPLACE FUNCTION public.dd_update_proficiency_review(p_pathway_run_id uuid, p_actor_app_user_id uuid, p_rating_summary text, p_comments text, p_development_plan_required boolean)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare r public.pathway_runs%rowtype;pd public.pathway_definitions%rowtype;a public.app_users%rowtype;begin
 select * into r from public.pathway_runs where id=p_pathway_run_id;if not found then raise exception 'Pathway run not found' using errcode='P0002';end if;select * into pd from public.pathway_definitions where id=r.pathway_definition_id;if pd.pathway_type<>'Operator Proficiency' then raise exception 'Operator Proficiency pathway required' using errcode='23514';end if;
 select * into a from public.app_users where id=p_actor_app_user_id and is_active;if not found or a.organisation_id<>r.organisation_id or a.app_role<>'trainer_assessor' then raise exception 'Trainer Assessor actor required' using errcode='42501';end if;
 update public.proficiency_reviews set rating_summary=p_rating_summary,comments=p_comments,development_plan_required=p_development_plan_required,rated_by_user_id=a.id,rated_at=now(),updated_at=now() where pathway_run_id=r.id;return jsonb_build_object('pathway_run_id',r.id,'development_plan_required',p_development_plan_required,'threshold_used',false,'actor',a.display_name);end;$function$;
