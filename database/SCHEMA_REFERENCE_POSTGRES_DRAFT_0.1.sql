-- FIVE-MILE GHOST — relational schema reference draft 0.1
-- Target dialect: PostgreSQL 15+ (proposal only; not executed or tested).
-- Do not apply to production. Reconcile with authenticated V-series originals first.
-- Preservation: additive migrations only; never overwrite historic source artifacts.

CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE IF NOT EXISTS project_record (
  record_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  record_type TEXT NOT NULL,
  title TEXT NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('proposed','drafted','implemented','tested','verified','released','retired')),
  source_reference TEXT,
  source_sha256 CHAR(64),
  version_label TEXT NOT NULL,
  owner_authority TEXT NOT NULL DEFAULT 'project_owner',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS provenance_record (
  provenance_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  source_type TEXT NOT NULL,
  source_uri TEXT,
  creator_reference TEXT,
  permission_basis TEXT,
  approval_reference TEXT,
  content_sha256 CHAR(64),
  source_version TEXT,
  captured_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  notes TEXT
);

CREATE TABLE IF NOT EXISTS jurisdiction (
  jurisdiction_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  parent_jurisdiction_id UUID REFERENCES jurisdiction(jurisdiction_id),
  name TEXT NOT NULL,
  jurisdiction_type TEXT NOT NULL,
  country_code CHAR(2),
  valid_from TIMESTAMPTZ NOT NULL,
  valid_until TIMESTAMPTZ,
  provenance_id UUID REFERENCES provenance_record(provenance_id),
  CHECK (valid_until IS NULL OR valid_until > valid_from)
);

CREATE TABLE IF NOT EXISTS world_location (
  location_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  parent_location_id UUID REFERENCES world_location(location_id),
  jurisdiction_id UUID REFERENCES jurisdiction(jurisdiction_id),
  name TEXT NOT NULL,
  location_type TEXT NOT NULL,
  latitude NUMERIC(9,6),
  longitude NUMERIC(9,6),
  valid_from TIMESTAMPTZ,
  valid_until TIMESTAMPTZ,
  provenance_id UUID REFERENCES provenance_record(provenance_id),
  CHECK (latitude IS NULL OR latitude BETWEEN -90 AND 90),
  CHECK (longitude IS NULL OR longitude BETWEEN -180 AND 180)
);

CREATE TABLE IF NOT EXISTS character_entity (
  character_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  display_name TEXT NOT NULL,
  entity_status TEXT NOT NULL DEFAULT 'active',
  home_location_id UUID REFERENCES world_location(location_id),
  provenance_id UUID REFERENCES provenance_record(provenance_id),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS organization_entity (
  organization_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  organization_type TEXT NOT NULL,
  jurisdiction_id UUID REFERENCES jurisdiction(jurisdiction_id),
  provenance_id UUID REFERENCES provenance_record(provenance_id)
);

CREATE TABLE IF NOT EXISTS character_relationship (
  relationship_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  from_character_id UUID NOT NULL REFERENCES character_entity(character_id),
  to_character_id UUID NOT NULL REFERENCES character_entity(character_id),
  relationship_type TEXT NOT NULL,
  valid_from TIMESTAMPTZ NOT NULL,
  valid_until TIMESTAMPTZ,
  CHECK (from_character_id <> to_character_id),
  CHECK (valid_until IS NULL OR valid_until > valid_from)
);

CREATE TABLE IF NOT EXISTS built_asset (
  asset_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  location_id UUID NOT NULL REFERENCES world_location(location_id),
  asset_type TEXT NOT NULL,
  name TEXT NOT NULL,
  operational_state TEXT NOT NULL DEFAULT 'operational',
  provenance_id UUID REFERENCES provenance_record(provenance_id)
);

CREATE TABLE IF NOT EXISTS living_species (
  species_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  common_name TEXT NOT NULL,
  scientific_name TEXT,
  species_group TEXT NOT NULL CHECK (species_group IN ('animal','plant','tree','other')),
  habitat_notes TEXT,
  provenance_id UUID REFERENCES provenance_record(provenance_id)
);

CREATE TABLE IF NOT EXISTS environmental_observation (
  observation_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  location_id UUID NOT NULL REFERENCES world_location(location_id),
  observed_at TIMESTAMPTZ NOT NULL,
  observation_type TEXT NOT NULL,
  wind_direction_degrees NUMERIC(6,2),
  wind_speed_mps NUMERIC(8,3),
  temperature_c NUMERIC(6,2),
  precipitation_mm NUMERIC(8,2),
  visibility_m NUMERIC(10,2),
  confidence NUMERIC(4,3) CHECK (confidence IS NULL OR confidence BETWEEN 0 AND 1),
  provenance_id UUID REFERENCES provenance_record(provenance_id),
  CHECK (wind_direction_degrees IS NULL OR wind_direction_degrees BETWEEN 0 AND 360),
  CHECK (wind_speed_mps IS NULL OR wind_speed_mps >= 0)
);

CREATE TABLE IF NOT EXISTS law_record (
  law_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  jurisdiction_id UUID NOT NULL REFERENCES jurisdiction(jurisdiction_id),
  title TEXT NOT NULL,
  citation TEXT,
  version_label TEXT NOT NULL,
  effective_from TIMESTAMPTZ NOT NULL,
  effective_until TIMESTAMPTZ,
  status TEXT NOT NULL,
  provenance_id UUID REFERENCES provenance_record(provenance_id),
  CHECK (effective_until IS NULL OR effective_until > effective_from)
);

CREATE TABLE IF NOT EXISTS world_event (
  event_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  event_type TEXT NOT NULL,
  lifecycle_state TEXT NOT NULL CHECK (lifecycle_state IN ('proposed','validated','authorized','active','contained','recovery','reviewed','archived')),
  jurisdiction_id UUID REFERENCES jurisdiction(jurisdiction_id),
  primary_location_id UUID REFERENCES world_location(location_id),
  occurred_from TIMESTAMPTZ,
  occurred_until TIMESTAMPTZ,
  severity TEXT,
  confidence NUMERIC(4,3) CHECK (confidence IS NULL OR confidence BETWEEN 0 AND 1),
  source_reference TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  CHECK (occurred_until IS NULL OR occurred_from IS NULL OR occurred_until >= occurred_from)
);

CREATE TABLE IF NOT EXISTS event_location (
  event_id UUID NOT NULL REFERENCES world_event(event_id),
  location_id UUID NOT NULL REFERENCES world_location(location_id),
  impact_role TEXT NOT NULL,
  PRIMARY KEY (event_id, location_id)
);

CREATE TABLE IF NOT EXISTS response_action (
  response_action_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  event_id UUID NOT NULL REFERENCES world_event(event_id),
  organization_id UUID REFERENCES organization_entity(organization_id),
  action_type TEXT NOT NULL,
  action_status TEXT NOT NULL,
  started_at TIMESTAMPTZ,
  completed_at TIMESTAMPTZ,
  decision_reference TEXT,
  notes TEXT,
  CHECK (completed_at IS NULL OR started_at IS NULL OR completed_at >= started_at)
);

CREATE TABLE IF NOT EXISTS recovery_task (
  recovery_task_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  event_id UUID NOT NULL REFERENCES world_event(event_id),
  location_id UUID REFERENCES world_location(location_id),
  task_type TEXT NOT NULL,
  task_status TEXT NOT NULL,
  priority TEXT,
  assigned_organization_id UUID REFERENCES organization_entity(organization_id),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  completed_at TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS narrative_entry (
  narrative_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  narrative_type TEXT NOT NULL,
  canon_status TEXT NOT NULL CHECK (canon_status IN ('proposal','approved','retired')),
  version_label TEXT NOT NULL,
  provenance_id UUID REFERENCES provenance_record(provenance_id),
  owner_approval_reference TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS narrative_event_link (
  narrative_id UUID NOT NULL REFERENCES narrative_entry(narrative_id),
  event_id UUID NOT NULL REFERENCES world_event(event_id),
  relationship_type TEXT NOT NULL,
  PRIMARY KEY (narrative_id, event_id, relationship_type)
);

CREATE TABLE IF NOT EXISTS media_release (
  release_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  release_type TEXT NOT NULL CHECK (release_type IN ('film','episode','special','repeat')),
  episode_or_film_number TEXT,
  version_label TEXT NOT NULL,
  premiere_at TIMESTAMPTZ,
  repeat_at TIMESTAMPTZ,
  audience_region TEXT,
  rights_status TEXT NOT NULL DEFAULT 'unverified',
  owner_approval_reference TEXT,
  CHECK (repeat_at IS NULL OR premiere_at IS NULL OR repeat_at::date <> premiere_at::date)
);

CREATE TABLE IF NOT EXISTS audit_event (
  audit_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  occurred_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  actor_reference TEXT NOT NULL,
  action TEXT NOT NULL,
  object_type TEXT NOT NULL,
  object_id UUID,
  correlation_id UUID,
  before_sha256 CHAR(64),
  after_sha256 CHAR(64),
  outcome TEXT NOT NULL,
  details JSONB NOT NULL DEFAULT '{}'::jsonb
);

CREATE INDEX IF NOT EXISTS idx_world_location_parent ON world_location(parent_location_id);
CREATE INDEX IF NOT EXISTS idx_world_event_time ON world_event(occurred_from);
CREATE INDEX IF NOT EXISTS idx_world_event_state ON world_event(lifecycle_state);
CREATE INDEX IF NOT EXISTS idx_environment_location_time ON environmental_observation(location_id, observed_at DESC);
CREATE INDEX IF NOT EXISTS idx_law_jurisdiction_effective ON law_record(jurisdiction_id, effective_from, effective_until);
CREATE INDEX IF NOT EXISTS idx_response_event ON response_action(event_id);
CREATE INDEX IF NOT EXISTS idx_recovery_event_status ON recovery_task(event_id, task_status);
CREATE INDEX IF NOT EXISTS idx_audit_object_time ON audit_event(object_type, object_id, occurred_at DESC);

-- Required before production:
-- * Define row-level access policies and roles; this draft intentionally grants no privileges.
-- * Add retention/deletion rules, tenant isolation, encryption strategy, and privacy classification.
-- * Add migration version table, migration checksums, pre/post validation, and tested rollback.
-- * Define idempotency/message-inbox/outbox tables for asynchronous integration traffic.
-- * Test constraints, concurrency, backup/restore, scale, and query plans on representative data.
-- * Validate schema against recovered source artifacts and owner-approved requirements.
