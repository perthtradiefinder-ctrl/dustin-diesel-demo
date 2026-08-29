begin;

create extension if not exists pgtap with schema extensions;
set local search_path = public, extensions;

select plan(27);

select has_table('public', 'organisations', 'organisations table exists');
select has_table('public', 'sites', 'sites table exists');
select has_table('public', 'app_users', 'app_users table exists');
select has_table('public', 'people', 'people table exists');
select has_table('public', 'work_items', 'work_items table exists');
select has_table('public', 'ready_checks', 'ready_checks table exists');
select has_table('public', 'ready_check_items', 'ready_check_items table exists');
select has_table('public', 'audit_events', 'audit_events table exists');

select ok(to_regprocedure('public.dd_reset_demo()') is not null, 'deterministic reset function exists');
select ok(to_regprocedure('public.dd_transition_work_item(uuid,dd_workflow_status,uuid,text)') is not null, 'controlled transition function exists');
select ok(to_regprocedure('public.dd_evaluate_ready_check(uuid,uuid)') is not null, 'Candidate Ready Check evaluator exists');

select is((select count(*) from public.people), 50::bigint, 'deterministic seed restores 50 synthetic people');
select is((select count(*) from public.work_items), 54::bigint, 'deterministic seed restores 54 work items');
select is((select count(*) from public.app_users), 6::bigint, 'deterministic seed restores six demo app users');

select is(
  (select count(distinct app_role) from public.app_users where is_active),
  6::bigint,
  'all six approved active demo roles are represented'
);

select is(
  (select count(*) from public.people where candidate_code !~ '^DD-DEMO-[0-9]{3}$'),
  0::bigint,
  'all candidate identifiers use the synthetic DD-DEMO pattern'
);

select is(
  (select count(*) from public.app_users where site_id is null),
  0::bigint,
  'all demo app users are site scoped'
);

select ok((select count(*) from public.work_items where status = 'Ready') > 0, 'Ready scenario exists');
select ok((select count(*) from public.work_items where status = 'Blocked') > 0, 'Blocked scenario exists');
select ok((select count(*) from public.person_requirements where status in ('Expiring','Expired','Required Not Completed','Query')) > 0, 'exception requirement scenarios exist');

select ok(
  not has_function_privilege('authenticated', 'public.dd_reset_demo()', 'EXECUTE'),
  'ordinary authenticated users cannot execute demo reset'
);

select ok(
  not exists (
    select 1
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'public'
      and p.proname like 'dd_%'
      and p.prosecdef
      and has_function_privilege('anon', p.oid, 'EXECUTE')
  ),
  'anon cannot execute Dustin & Diesel SECURITY DEFINER functions'
);

select throws_ok(
  format(
    'select public.dd_transition_work_item(%L::uuid, %L::public.dd_workflow_status, %L::uuid, %L)',
    (select id from public.work_items where status = 'Blocked' limit 1),
    'In Progress',
    (select id from public.app_users where app_role = 'trainer_assessor' limit 1),
    'pgTAP forbidden transition check'
  ),
  '23514',
  null,
  'Blocked -> In Progress is rejected'
);

select throws_ok(
  format(
    'select public.dd_transition_work_item(%L::uuid, %L::public.dd_workflow_status, %L::uuid, %L)',
    (select id from public.work_items where status = 'Blocked' limit 1),
    'Ready',
    (select id from public.app_users where app_role = 'trainer_assessor' limit 1),
    'pgTAP forbidden transition check'
  ),
  '23514',
  null,
  'Blocked -> Ready is rejected; Ready Check must be rerun'
);

select throws_ok(
  format(
    'select public.dd_transition_work_item(%L::uuid, %L::public.dd_workflow_status, %L::uuid, %L)',
    (select id from public.work_items where status = 'Planned' limit 1),
    'Ready',
    (select id from public.app_users where app_role = 'trainer_assessor' limit 1),
    'pgTAP forbidden transition check'
  ),
  '23514',
  null,
  'Planned -> Ready is rejected; Ready Check Required cannot be skipped'
);

select throws_ok(
  format(
    'select public.dd_transition_work_item(%L::uuid, %L::public.dd_workflow_status, %L::uuid, %L)',
    (select id from public.work_items where status = 'Delivered' limit 1),
    'Closed',
    (select id from public.app_users where app_role = 'trainer_assessor' limit 1),
    'pgTAP forbidden transition check'
  ),
  '23514',
  null,
  'Delivered -> Closed is rejected'
);

select throws_ok(
  format(
    'select public.dd_record_human_outcome(%L::uuid, %L::uuid, %L::public.dd_human_outcome, %L, null)',
    (
      select pr.id
      from public.pathway_runs pr
      join public.pathway_definitions pd on pd.id = pr.pathway_definition_id
      where pd.requires_human_outcome
      limit 1
    ),
    (select id from public.app_users where app_role = 'training_admin' limit 1),
    'Competent',
    'pgTAP authority separation check'
  ),
  '42501',
  null,
  'Training Administrator cannot enter assessor human outcomes'
);

select * from finish();
rollback;
