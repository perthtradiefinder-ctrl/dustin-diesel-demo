-- RECONSTRUCTED CURRENT-SCHEMA BASELINE
-- Source: Dustin-Diesel-Demo (qalqydxztrmujbzixulr)
-- The original historical SQL predates this dedicated repository.
-- This file preserves the first known remote migration version while reconstructing
-- the current controlled schema for fresh rebuilds. Do not re-apply to the live project.

create schema if not exists private;
create extension if not exists pgcrypto with schema extensions;

CREATE TYPE public.dd_app_role AS ENUM ('trainer_assessor', 'training_admin', 'training_manager', 'supervisor', 'read_only_auditor', 'demo_admin');
CREATE TYPE public.dd_approval_state AS ENUM ('Not Required', 'Pending', 'Approved', 'Rejected', 'Query');
CREATE TYPE public.dd_human_outcome AS ENUM ('Pending', 'Competent', 'Not Yet Competent', 'Completed', 'Observation Only', 'Query');
CREATE TYPE public.dd_pathway_type AS ENUM ('NRT', 'VOC', 'SME-supported VOC', 'Training Permit', 'Operator Proficiency', 'Field Interaction', 'External Training Request');
CREATE TYPE public.dd_priority AS ENUM ('Critical', 'High', 'Normal', 'Low');
CREATE TYPE public.dd_ready_result AS ENUM ('Pending', 'Ready', 'Blocked');
CREATE TYPE public.dd_requirement_status AS ENUM ('Current', 'Expiring', 'Expired', 'Required Not Completed', 'Not Required', 'Query');
CREATE TYPE public.dd_step_state AS ENUM ('Pending', 'Complete', 'Not Applicable', 'Query');
CREATE TYPE public.dd_sync_state AS ENUM ('Manual', 'Current', 'Pending', 'Stale', 'Failed', 'Query');
CREATE TYPE public.dd_workflow_status AS ENUM ('Planned', 'Ready Check Required', 'Ready', 'Blocked', 'In Progress', 'Delivered', 'Paperwork Check Required', 'Ready to File', 'Filed or Sent', 'Closed', 'Query');
