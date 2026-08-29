-- RECONSTRUCTED CURRENT-SCHEMA BASELINE — SECURITY/IDENTITY HELPERS
-- Historical version retained for remote-history alignment.

CREATE OR REPLACE FUNCTION private.dd_current_app_role()
 RETURNS dd_app_role
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'auth', 'pg_catalog'
AS $function$
  select u.app_role
  from public.app_users u
  where u.auth_user_id = auth.uid()
    and u.is_active
  limit 1
$function$;

CREATE OR REPLACE FUNCTION private.dd_current_app_user_id()
 RETURNS uuid
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'auth', 'pg_catalog'
AS $function$
  select u.id
  from public.app_users u
  where u.auth_user_id = auth.uid()
    and u.is_active
  limit 1
$function$;

CREATE OR REPLACE FUNCTION private.dd_current_org_id()
 RETURNS uuid
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'auth', 'pg_catalog'
AS $function$
  select u.organisation_id
  from public.app_users u
  where u.auth_user_id = auth.uid()
    and u.is_active
  limit 1
$function$;

CREATE OR REPLACE FUNCTION public.dd_can_enter_human_outcome()
 RETURNS boolean
 LANGUAGE sql
 STABLE
 SET search_path TO 'public', 'pg_catalog'
AS $function$
  select coalesce(public.dd_current_app_role() in ('trainer_assessor','demo_admin'), false)
$function$;

CREATE OR REPLACE FUNCTION public.dd_can_manage_imports()
 RETURNS boolean
 LANGUAGE sql
 STABLE
 SET search_path TO 'public', 'pg_catalog'
AS $function$
  select coalesce(public.dd_current_app_role() in ('training_admin','demo_admin'), false)
$function$;

CREATE OR REPLACE FUNCTION public.dd_current_app_role()
 RETURNS dd_app_role
 LANGUAGE sql
 STABLE
 SET search_path TO 'private', 'pg_catalog'
AS $function$ select private.dd_current_app_role() $function$;

CREATE OR REPLACE FUNCTION public.dd_current_app_user_id()
 RETURNS uuid
 LANGUAGE sql
 STABLE
 SET search_path TO 'public', 'auth', 'pg_temp'
AS $function$
  select case
    when auth.uid() is not null then (
      select u.id
      from public.app_users u
      where u.auth_user_id = auth.uid()
        and u.is_active
      limit 1
    )
    else nullif(current_setting('dd.actor_app_user_id', true), '')::uuid
  end
$function$;

CREATE OR REPLACE FUNCTION public.dd_current_org_id()
 RETURNS uuid
 LANGUAGE sql
 STABLE
 SET search_path TO 'private', 'pg_catalog'
AS $function$ select private.dd_current_org_id() $function$;

CREATE OR REPLACE FUNCTION public.dd_current_site_id()
 RETURNS uuid
 LANGUAGE sql
 STABLE
 SET search_path TO 'public', 'auth', 'pg_temp'
AS $function$
  select u.site_id
  from public.app_users u
  where u.auth_user_id = auth.uid()
    and u.is_active
  limit 1
$function$;

CREATE OR REPLACE FUNCTION public.dd_fixture_uuid(p_key text)
 RETURNS uuid
 LANGUAGE sql
 IMMUTABLE
 SET search_path TO 'pg_catalog'
AS $function$
  select (
    substr(md5('dustin-diesel:' || p_key),1,8) || '-' ||
    substr(md5('dustin-diesel:' || p_key),9,4) || '-' ||
    substr(md5('dustin-diesel:' || p_key),13,4) || '-' ||
    substr(md5('dustin-diesel:' || p_key),17,4) || '-' ||
    substr(md5('dustin-diesel:' || p_key),21,12)
  )::uuid
$function$;

CREATE OR REPLACE FUNCTION public.dd_is_admin_or_manager()
 RETURNS boolean
 LANGUAGE sql
 STABLE
 SET search_path TO 'public', 'pg_catalog'
AS $function$
  select coalesce(public.dd_current_app_role() in ('training_admin','training_manager'), false)
$function$;

CREATE OR REPLACE FUNCTION public.dd_is_demo_admin()
 RETURNS boolean
 LANGUAGE sql
 STABLE
 SET search_path TO 'public', 'pg_catalog'
AS $function$
  select coalesce(public.dd_current_app_role() = 'demo_admin', false)
$function$;

CREATE OR REPLACE FUNCTION public.dd_is_manager()
 RETURNS boolean
 LANGUAGE sql
 STABLE
 SET search_path TO 'public', 'pg_catalog'
AS $function$
  select coalesce(public.dd_current_app_role() = 'training_manager', false)
$function$;

CREATE OR REPLACE FUNCTION public.dd_is_training_staff()
 RETURNS boolean
 LANGUAGE sql
 STABLE
 SET search_path TO 'public', 'pg_catalog'
AS $function$
  select coalesce(public.dd_current_app_role() in ('trainer_assessor','training_admin','demo_admin'), false)
$function$;

CREATE OR REPLACE FUNCTION public.dd_person_in_current_site(p_person_id uuid)
 RETURNS boolean
 LANGUAGE sql
 STABLE
 SET search_path TO 'public', 'auth', 'pg_temp'
AS $function$
  select exists(
    select 1
    from public.people p
    where p.id = p_person_id
      and p.organisation_id = public.dd_current_org_id()
      and p.site_id = public.dd_current_site_id()
  )
$function$;

CREATE OR REPLACE FUNCTION public.dd_touch_updated_at()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO 'public', 'pg_catalog'
AS $function$
begin
  new.updated_at = now();
  return new;
end;
$function$;

CREATE OR REPLACE FUNCTION public.dd_work_item_in_current_site(p_work_item_id uuid)
 RETURNS boolean
 LANGUAGE sql
 STABLE
 SET search_path TO 'public', 'auth', 'pg_temp'
AS $function$
  select exists(
    select 1
    from public.work_items w
    join public.people p on p.id = w.person_id
    where w.id = p_work_item_id
      and w.organisation_id = public.dd_current_org_id()
      and p.site_id = public.dd_current_site_id()
  )
$function$;
