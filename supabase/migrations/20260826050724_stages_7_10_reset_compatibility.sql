-- RECONSTRUCTED CURRENT-SCHEMA BASELINE — RLS POLICIES PART 2
-- Historical version retained for remote-history alignment.

CREATE POLICY organisations_read_own ON public.organisations AS PERMISSIVE FOR SELECT TO authenticated USING ((id = dd_current_org_id()));
CREATE POLICY pathway_definitions_read_own_org ON public.pathway_definitions AS PERMISSIVE FOR SELECT TO authenticated USING ((organisation_id = dd_current_org_id()));
CREATE POLICY pathway_runs_insert_training_staff ON public.pathway_runs AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((organisation_id = dd_current_org_id()) AND dd_is_training_staff()));
CREATE POLICY pathway_runs_read_own_org ON public.pathway_runs AS PERMISSIVE FOR SELECT TO authenticated USING ((organisation_id = dd_current_org_id()));
CREATE POLICY pathway_runs_update_training_staff ON public.pathway_runs AS PERMISSIVE FOR UPDATE TO authenticated USING (((organisation_id = dd_current_org_id()) AND dd_is_training_staff())) WITH CHECK (((organisation_id = dd_current_org_id()) AND dd_is_training_staff()));
CREATE POLICY pathway_step_definitions_read_own_org ON public.pathway_step_definitions AS PERMISSIVE FOR SELECT TO authenticated USING ((organisation_id = dd_current_org_id()));
CREATE POLICY pathway_step_records_insert_training_staff ON public.pathway_step_records AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((organisation_id = dd_current_org_id()) AND dd_is_training_staff()));
CREATE POLICY pathway_step_records_read_own_org ON public.pathway_step_records AS PERMISSIVE FOR SELECT TO authenticated USING ((organisation_id = dd_current_org_id()));
CREATE POLICY pathway_step_records_update_training_staff ON public.pathway_step_records AS PERMISSIVE FOR UPDATE TO authenticated USING (((organisation_id = dd_current_org_id()) AND dd_is_training_staff())) WITH CHECK (((organisation_id = dd_current_org_id()) AND dd_is_training_staff()));
CREATE POLICY people_insert_admin ON public.people AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((organisation_id = dd_current_org_id()) AND (site_id = dd_current_site_id()) AND dd_can_manage_imports()));
CREATE POLICY people_read_own_site ON public.people AS PERMISSIVE FOR SELECT TO authenticated USING (((organisation_id = dd_current_org_id()) AND (site_id = dd_current_site_id())));
CREATE POLICY people_update_admin ON public.people AS PERMISSIVE FOR UPDATE TO authenticated USING (((organisation_id = dd_current_org_id()) AND (site_id = dd_current_site_id()) AND dd_can_manage_imports())) WITH CHECK (((organisation_id = dd_current_org_id()) AND (site_id = dd_current_site_id()) AND dd_can_manage_imports()));
CREATE POLICY permit_hours_insert_training_staff ON public.permit_hours AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((organisation_id = dd_current_org_id()) AND dd_is_training_staff()));
CREATE POLICY permit_hours_read_own_org ON public.permit_hours AS PERMISSIVE FOR SELECT TO authenticated USING ((organisation_id = dd_current_org_id()));
CREATE POLICY permit_hours_update_training_staff ON public.permit_hours AS PERMISSIVE FOR UPDATE TO authenticated USING (((organisation_id = dd_current_org_id()) AND dd_is_training_staff())) WITH CHECK (((organisation_id = dd_current_org_id()) AND dd_is_training_staff()));
CREATE POLICY person_requirements_insert_training_staff ON public.person_requirements AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((organisation_id = dd_current_org_id()) AND dd_is_training_staff()));
CREATE POLICY person_requirements_read_own_org ON public.person_requirements AS PERMISSIVE FOR SELECT TO authenticated USING ((organisation_id = dd_current_org_id()));
CREATE POLICY person_requirements_update_training_staff ON public.person_requirements AS PERMISSIVE FOR UPDATE TO authenticated USING (((organisation_id = dd_current_org_id()) AND dd_is_training_staff())) WITH CHECK (((organisation_id = dd_current_org_id()) AND dd_is_training_staff()));
CREATE POLICY proficiency_reviews_insert_training_staff ON public.proficiency_reviews AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((organisation_id = dd_current_org_id()) AND dd_is_training_staff()));
CREATE POLICY proficiency_reviews_read_own_org ON public.proficiency_reviews AS PERMISSIVE FOR SELECT TO authenticated USING ((organisation_id = dd_current_org_id()));
CREATE POLICY proficiency_reviews_update_training_staff ON public.proficiency_reviews AS PERMISSIVE FOR UPDATE TO authenticated USING (((organisation_id = dd_current_org_id()) AND dd_is_training_staff())) WITH CHECK (((organisation_id = dd_current_org_id()) AND dd_is_training_staff()));
CREATE POLICY ready_check_items_insert_training_staff ON public.ready_check_items AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((organisation_id = dd_current_org_id()) AND dd_is_training_staff()));
CREATE POLICY ready_check_items_read_own_org ON public.ready_check_items AS PERMISSIVE FOR SELECT TO authenticated USING ((organisation_id = dd_current_org_id()));
CREATE POLICY ready_check_items_update_training_staff ON public.ready_check_items AS PERMISSIVE FOR UPDATE TO authenticated USING (((organisation_id = dd_current_org_id()) AND dd_is_training_staff())) WITH CHECK (((organisation_id = dd_current_org_id()) AND dd_is_training_staff()));
