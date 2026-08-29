-- RECONSTRUCTED CURRENT-SCHEMA BASELINE — PRIVILEGES / FUNCTION EXECUTION
-- Historical version retained for remote-history alignment.
-- Security-definer RPCs and reset/seed functions are intentionally not executable
-- by anon/authenticated roles. This preserves the accepted Stage 3 least-privilege posture.

GRANT USAGE ON SCHEMA public TO anon, authenticated, service_role;
GRANT USAGE ON SCHEMA private TO authenticated;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO anon, authenticated, service_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO anon, authenticated, service_role;

-- Default function EXECUTE is too broad for security-definer functions.
REVOKE EXECUTE ON ALL FUNCTIONS IN SCHEMA public FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON ALL FUNCTIONS IN SCHEMA private FROM PUBLIC, anon, authenticated, service_role;

-- Service role is the only application role allowed to call privileged/reset/service RPCs.
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO service_role;

-- Authenticated users require only identity/authorization helpers used by RLS and guards.
GRANT EXECUTE ON FUNCTION private.dd_current_app_role() TO authenticated;
GRANT EXECUTE ON FUNCTION private.dd_current_app_user_id() TO authenticated;
GRANT EXECUTE ON FUNCTION private.dd_current_org_id() TO authenticated;

GRANT EXECUTE ON FUNCTION public.dd_current_app_role() TO authenticated;
GRANT EXECUTE ON FUNCTION public.dd_current_app_user_id() TO authenticated;
GRANT EXECUTE ON FUNCTION public.dd_current_org_id() TO authenticated;
GRANT EXECUTE ON FUNCTION public.dd_current_site_id() TO authenticated;
GRANT EXECUTE ON FUNCTION public.dd_is_admin_or_manager() TO authenticated;
GRANT EXECUTE ON FUNCTION public.dd_is_demo_admin() TO authenticated;
GRANT EXECUTE ON FUNCTION public.dd_is_manager() TO authenticated;
GRANT EXECUTE ON FUNCTION public.dd_is_training_staff() TO authenticated;
GRANT EXECUTE ON FUNCTION public.dd_can_enter_human_outcome() TO authenticated;
GRANT EXECUTE ON FUNCTION public.dd_can_manage_imports() TO authenticated;
GRANT EXECUTE ON FUNCTION public.dd_person_in_current_site(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.dd_work_item_in_current_site(uuid) TO authenticated;

-- Technical reset/seed functions remain service_role/postgres only.
REVOKE EXECUTE ON FUNCTION public.dd_reset_demo() FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.dd_reset_demo_stage_1_3() FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.dd_reset_demo_stage_4_6() FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.dd_seed_stage_4_6() FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.dd_seed_stage_7_10() FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.dd_seed_demo_stage3_roles() FROM PUBLIC, anon, authenticated;
