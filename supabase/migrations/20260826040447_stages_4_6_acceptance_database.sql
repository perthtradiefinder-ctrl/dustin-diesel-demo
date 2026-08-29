-- RECONSTRUCTED CURRENT-SCHEMA BASELINE — RESET WRAPPERS
-- Historical version retained for remote-history alignment.

CREATE OR REPLACE FUNCTION public.dd_reset_demo()
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$declare base_result jsonb;stage_result jsonb;begin base_result:=public.dd_reset_demo_stage_4_6();stage_result:=public.dd_seed_stage_7_10();return base_result||jsonb_build_object('stages_7_10',stage_result);end;$function$;

CREATE OR REPLACE FUNCTION public.dd_reset_demo_stage_4_6()
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare
  base_result jsonb;
  stage_result jsonb;
begin
  base_result := public.dd_reset_demo_stage_1_3();
  stage_result := public.dd_seed_stage_4_6();
  return base_result || jsonb_build_object('stages_4_6', stage_result);
end;
$function$;

CREATE OR REPLACE FUNCTION public.dd_seed_demo_stage3_roles()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare
  v_is_demo boolean;
begin
  select o.is_demo into v_is_demo
  from public.organisations o
  where o.id = new.organisation_id;

  if coalesce(v_is_demo,false) and new.fixture_key = 'site:perth-training' then
    insert into public.app_users(
      id, organisation_id, site_id, fixture_key, auth_user_id, display_name, app_role,
      is_active, created_at, updated_at
    ) values
      (
        public.dd_fixture_uuid('app-user:read-only-auditor'), new.organisation_id, new.id,
        'app-user:read-only-auditor', public.dd_fixture_uuid('auth:read-only-auditor'),
        'Ari Demo Auditor', 'read_only_auditor', true, new.created_at, new.created_at
      ),
      (
        public.dd_fixture_uuid('app-user:demo-admin'), new.organisation_id, new.id,
        'app-user:demo-admin', public.dd_fixture_uuid('auth:demo-admin'),
        'Devon Demo Administrator', 'demo_admin', true, new.created_at, new.created_at
      )
    on conflict (fixture_key) do update
      set organisation_id = excluded.organisation_id,
          site_id = excluded.site_id,
          auth_user_id = excluded.auth_user_id,
          display_name = excluded.display_name,
          app_role = excluded.app_role,
          is_active = true,
          updated_at = excluded.updated_at;
  end if;
  return new;
end;
$function$;
