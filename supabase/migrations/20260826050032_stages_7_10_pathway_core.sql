-- RECONSTRUCTED CURRENT-SCHEMA BASELINE — TRIGGERS
-- Historical version retained for remote-history alignment.

CREATE TRIGGER trg_app_configuration_touch BEFORE UPDATE ON app_configuration FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_app_users_default_demo_site BEFORE INSERT OR UPDATE OF organisation_id, site_id ON app_users FOR EACH ROW EXECUTE FUNCTION dd_default_demo_app_user_site();
CREATE TRIGGER trg_app_users_touch BEFORE UPDATE ON app_users FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_assessment_signatures_touch BEFORE UPDATE ON assessment_signatures FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_assessment_steps_touch BEFORE UPDATE ON assessment_steps FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_assessments_human_outcome_guard BEFORE INSERT OR UPDATE ON assessments FOR EACH ROW EXECUTE FUNCTION dd_enforce_assessment_human_outcome();
CREATE TRIGGER trg_assessments_touch BEFORE UPDATE ON assessments FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_closeout_items_touch BEFORE UPDATE ON closeout_items FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_departments_touch BEFORE UPDATE ON departments FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_evidence_flags_human_outcome AFTER DELETE OR UPDATE OF is_complete, evidence_reference ON evidence_items FOR EACH ROW EXECUTE FUNCTION dd_flag_outcome_evidence_inconsistency();
CREATE TRIGGER trg_evidence_items_touch BEFORE UPDATE ON evidence_items FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_organisations_touch BEFORE UPDATE ON organisations FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_people_touch BEFORE UPDATE ON people FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_permit_hours_touch BEFORE UPDATE ON permit_hours FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_person_requirements_audit_status AFTER UPDATE ON person_requirements FOR EACH ROW EXECUTE FUNCTION dd_audit_requirement_change();
CREATE TRIGGER trg_person_requirements_touch BEFORE UPDATE ON person_requirements FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_ready_check_items_touch BEFORE UPDATE ON ready_check_items FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_ready_checks_manager_approval BEFORE INSERT OR UPDATE ON ready_checks FOR EACH ROW EXECUTE FUNCTION dd_enforce_ready_check_manager_approval();
CREATE TRIGGER trg_ready_checks_manager_scope BEFORE UPDATE ON ready_checks FOR EACH ROW EXECUTE FUNCTION dd_limit_manager_ready_check_update();
CREATE TRIGGER trg_ready_checks_result_guard BEFORE INSERT OR UPDATE ON ready_checks FOR EACH ROW EXECUTE FUNCTION dd_enforce_ready_check_result();
CREATE TRIGGER trg_ready_checks_touch BEFORE UPDATE ON ready_checks FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_recurring_tasks_touch BEFORE UPDATE ON recurring_tasks FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_requirements_touch BEFORE UPDATE ON requirements FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_roles_touch BEFORE UPDATE ON roles FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_sites_seed_demo_stage3_roles AFTER INSERT ON sites FOR EACH ROW EXECUTE FUNCTION dd_seed_demo_stage3_roles();
CREATE TRIGGER trg_sites_touch BEFORE UPDATE ON sites FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_source_systems_touch BEFORE UPDATE ON source_systems FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_training_permits_manager_approval BEFORE INSERT OR UPDATE ON training_permits FOR EACH ROW EXECUTE FUNCTION dd_enforce_permit_management_approval();
CREATE TRIGGER trg_training_permits_touch BEFORE UPDATE ON training_permits FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_training_requests_manager_approval BEFORE INSERT OR UPDATE ON training_requests FOR EACH ROW EXECUTE FUNCTION dd_enforce_training_request_approval();
CREATE TRIGGER trg_training_requests_touch BEFORE UPDATE ON training_requests FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_work_items_audit_status BEFORE UPDATE ON work_items FOR EACH ROW EXECUTE FUNCTION dd_audit_state_change();
CREATE TRIGGER trg_work_items_touch BEFORE UPDATE ON work_items FOR EACH ROW EXECUTE FUNCTION dd_touch_updated_at();
CREATE TRIGGER trg_work_items_transition_guard BEFORE UPDATE OF status ON work_items FOR EACH ROW EXECUTE FUNCTION dd_enforce_work_item_transition();
