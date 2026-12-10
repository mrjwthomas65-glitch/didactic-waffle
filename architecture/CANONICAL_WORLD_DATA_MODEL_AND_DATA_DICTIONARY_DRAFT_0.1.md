# FIVE-MILE GHOST — Canonical World Data Model and Data Dictionary
**Version:** Draft 0.1  
**Status:** Additive engineering specification; not implemented, migrated, or tested.  
**Branch:** `development/owner-directives-2026-12-09`  
**Authority:** Project owner retains final authority over all project decisions.  
**Preservation:** This file supplements existing drafts. It does not replace V63/R2, any pre-November 9 original, or any authenticated source. No original file is modified.

## 1. Purpose and design decision

This document converts the Database Analysis Draft 0.2 into a first logical data model. It defines stable identities, key relationships, record ownership, provenance, privacy boundaries, temporal behavior, and initial acceptance tests.

**Recommended direction:** use a relational authoritative system of record, with explicit spatial and temporal support, append-only history for consequential changes, and separately rebuildable read models and caches. Keep large media outside transactional tables in controlled object storage; retain metadata, rights, hashes, and provenance in the database.

This is a logical model, not a vendor selection. A database engine, hosting design, global concurrency target, and cost model must wait for a measured prototype.

## 2. Design invariants

1. IDs are immutable, globally unique within their declared namespace, and never recycled.
2. Display names, usernames, callsigns, filenames, and coordinates are not primary keys.
3. Player account identity, in-world person/character identity, simulation-agent identity, and story/canon identity are separate concepts.
4. Every consequential record has provenance, lifecycle state, and an auditable change path.
5. World time, event occurrence time, and database-recording time are distinct.
6. Laws and policies are jurisdiction-scoped and effective-dated; no universal law is assumed.
7. AI-generated content is untrusted until reviewed and approved for the intended use.
8. The approved Commander photograph is a protected source asset. A derivative may be created only under the approved identity and asset rules; no replacement before owner-authorized retirement.
9. Corrections append traceable amendments; they do not silently erase consequential history.
10. Private player data is segregated from public simulation and narrative data.
11. Derived indexes, analytics, caches, and render projections are rebuildable and never the sole home of authoritative facts.
12. A rewrite is never labeled or represented as an authenticated historical original.

## 3. Naming and field conventions

- Table names: singular PascalCase in documentation; physical naming is implementation-specific.
- Primary key: `<entity>_id`, opaque UUID/ULID or equivalent.
- Foreign key: `<referenced_entity>_id`.
- Timestamps: UTC instant plus explicit source/time-zone context when local civil time matters.
- Effective intervals: half-open intervals `[valid_from, valid_to)`; null `valid_to` means open-ended.
- Coordinates: geometry plus explicit coordinate reference system, units, altitude datum, and precision.
- Enumerations: versioned controlled vocabularies, not free-form strings for machine-governed state.
- Money: integer minor units plus ISO currency code; never floating-point currency.
- Measurements: numeric value plus unit and measurement method.
- Hashes: algorithm identifier plus digest; do not assume one hash algorithm forever.
- Unknown, not applicable, withheld, and not yet reviewed are different states. Do not overload null to mean all four.

## 4. Common record envelope

Apply the following fields to authoritative domain records where relevant. Do not force meaningless fields into every table; shared base records or consistent conventions are acceptable.

| Field | Type / rule | Meaning |
|---|---|---|
| id | immutable ID | Stable record identity |
| schema_version | controlled version | Shape of this record |
| lifecycle_status | enum | proposed, active, suspended, retired, corrected, tombstoned |
| created_at | UTC instant | When system first recorded it |
| updated_at | UTC instant | Latest metadata update |
| valid_from / valid_to | UTC or scoped civil-time interval | When the fact applies in the simulated world |
| occurred_at | UTC instant or local-time tuple | When represented event occurred |
| jurisdiction_id | nullable FK | Applicable jurisdiction, when relevant |
| source_kind / source_ref | controlled kind + reference | Origin of the fact |
| created_by | actor/service ID | Responsible creator |
| approval_state | enum | unreviewed, pending, approved, rejected, revoked |
| approved_by / approved_at | nullable actor + instant | Approval evidence |
| provenance_ref | FK/reference | Source and evidence record |
| correlation_id | opaque ID | Connect related service operations |
| idempotency_key | scoped unique key | Prevent duplicate effects on retry |
| privacy_class | enum | public, player-private, restricted, sensitive-operational |
| change_reason | text/code | Why a correction or state transition occurred |

## 5. Logical domain model

### 5.1 Identity, access, and player boundary

| Entity | Primary key | Required attributes / rules | Data owner |
|---|---|---|---|
| Account | account_id | status, created_at, authentication_subject_ref; no plaintext credential | Identity service |
| PlayerProfile | player_profile_id | account_id unique FK, locale, accessibility preferences, consent reference | Player service |
| Character | character_id | player_profile_id nullable, world_id, display_name, lifecycle_status | Character service |
| CharacterIdentityVersion | identity_version_id | character_id, version, approved appearance/biography refs, effective interval, approval | Character governance |
| SimulationAgent | agent_id | world_id, agent_kind, behavior_profile_version, simulation_scope | Simulation service |
| Role | role_id | stable role code, description, scope | Authorization service |
| Permission | permission_id | action/resource/scope tuple, policy version | Authorization service |
| AccountRole | account_role_id | account_id, role_id, scope, valid interval, granted_by | Authorization service |
| ConsentRecord | consent_id | account_id, purpose, policy version, choice, timestamp, withdrawal timestamp | Privacy service |
| SecurityAuditEvent | audit_event_id | actor, action, target, result, timestamp, correlation_id; redact secrets | Security service |

**Boundary rule:** public world simulation and AI narrative services must not query private account contact data. They receive purpose-limited projections. A character can exist without a linked player account; an account can exist without an in-world character.

### 5.2 World, geography, and directional coverage

| Entity | Primary key | Required attributes / rules | Data owner |
|---|---|---|---|
| World | world_id | world_version, simulation_clock_policy, canon_policy_version | World service |
| Region | region_id | world_id, parent_region_id nullable, region_type, boundary geometry | Geography service |
| Place | place_id | region_id, place_type, name/localized names, geometry | Geography service |
| SpatialCell | spatial_cell_id | world_id, grid_scheme, cell_key, bounds geometry, level_of_detail | Geography service |
| Jurisdiction | jurisdiction_id | parent_jurisdiction_id, jurisdiction_type, authoritative name, boundary, source | Legal registry |
| PlaceJurisdiction | place_jurisdiction_id | place_id, jurisdiction_id, valid interval, authority_basis | Legal registry |
| CoverageCheck | coverage_check_id | scope, direction/volume, software version, result, evidence, defect refs | QA service |

Coverage must include north, south, east, west, above, below, interiors, underground spaces where relevant, boundaries, and occluded areas. Directional checks are coverage evidence, not merely camera orientation. Geometry must declare coordinate reference system and units.

### 5.3 People, society, education, and careers

| Entity | Primary key | Required attributes / rules | Data owner |
|---|---|---|---|
| Person | person_id | world_id, fictional_person_flag, identity_profile_ref, lifecycle state | Society simulation |
| Household | household_id | place_id, household_type, status | Society simulation |
| HouseholdMembership | household_membership_id | person_id, household_id, relationship label, valid interval | Society simulation |
| Organization | organization_id | org_type, jurisdiction_id, status, public/private classification | Institutions service |
| OrganizationMembership | organization_membership_id | person_id, organization_id, role, valid interval | Institutions service |
| Occupation | occupation_id | occupation_code, description, locale/jurisdiction mapping | Careers service |
| CareerEpisode | career_episode_id | person_id, occupation_id, employer organization nullable, start/end, outcome | Careers service |
| Skill | skill_id | controlled skill code, level scale version | Education service |
| PersonSkill | person_skill_id | person_id, skill_id, level, evidence/source, valid interval | Education service |
| EducationProgram | education_program_id | provider organization, program version, prerequisites, outcome | Education service |
| EducationParticipation | participation_id | person_id, program_id, status, dates, outcome | Education service |
| LifeEvent | life_event_id | person_id, event kind, occurred_at, effects, provenance | Society simulation |

Represent people as fictional agents with needs, routines, relationships, skills, opportunities, and changing circumstances. Avoid demographic stereotypes and do not infer sensitive traits from generated appearance or dialogue. Career outcomes should be explainable through experience, qualifications, choices, opportunity, and local conditions.

### 5.4 Buildings, roads, utilities, and public infrastructure

| Entity | Primary key | Required attributes / rules | Data owner |
|---|---|---|---|
| Building | building_id | place_id, building_type, geometry, accessibility profile, lifecycle | Infrastructure service |
| BuildingComponent | component_id | building_id, component_type, condition, maintenance interval | Infrastructure service |
| RoadSegment | road_segment_id | place_id, geometry, road class, jurisdiction_id, speed policy ref | Mobility service |
| Lane | lane_id | road_segment_id, direction, lane type, geometry, status | Mobility service |
| LaneConnection | lane_connection_id | from_lane_id, to_lane_id, movement type, restrictions | Mobility service |
| Intersection | intersection_id | place_id, geometry, control type, jurisdiction_id | Mobility service |
| TrafficRuleSet | traffic_rule_set_id | jurisdiction_id, version, source, effective interval | Legal/mobility registry |
| TrafficSignal | signal_id | intersection_id, control plan version, state, timing policy | Mobility service |
| Vehicle | vehicle_id | world_id, vehicle type, dimensions, current state ref | Mobility simulation |
| DriverPolicy | driver_policy_id | policy version, jurisdiction profile, safety parameters | Mobility simulation |
| UtilityNetwork | utility_network_id | network type, operator organization, jurisdiction | Infrastructure service |
| UtilityNode | utility_node_id | network_id, place_id, node type, capacity metadata | Infrastructure service |
| UtilityEdge | utility_edge_id | network_id, from_node, to_node, capacity, condition | Infrastructure service |
| AssetCondition | asset_condition_id | asset type/id, condition, observed_at, source | Maintenance service |
| WorkOrder | work_order_id | asset ref, priority, task, assigned organization, status, due date | Maintenance service |

Merging traffic is governed by road geometry, lane connections, permitted movements, current traffic state, safe gaps, visibility, road condition, and applicable effective-dated jurisdiction rules. Do not encode one universal merge behavior for all countries or road designs. Rendering must reflect authoritative simulation state.

### 5.5 Ecology, weather, and natural systems

| Entity | Primary key | Required attributes / rules | Data owner |
|---|---|---|---|
| Species | species_id | species code, habitat requirements, reviewed reference | Ecology service |
| AnimalAgent | animal_id | species_id, habitat_id, state, simulation behavior version | Ecology simulation |
| Plant | plant_id | species_id, place/cell, growth state, seasonal state | Ecology simulation |
| Habitat | habitat_id | place/cell, habitat type, condition, area | Ecology service |
| EcosystemObservation | observation_id | location, observed_at, variables, source/confidence | Ecology service |
| WeatherState | weather_state_id | spatial scope, time interval, variables, simulation version | Environment service |
| WindField | wind_field_id | spatial scope, vector field reference, units, time interval | Environment service |
| WaterSystem | water_system_id | system type, geometry, flow/level state, source | Environment service |
| EnvironmentalEvent | environmental_event_id | event type, footprint, severity model version, lifecycle | Environment service |

Separate visual effects from simulated facts. Wind, weather, seasons, water, trees, wildlife, habitat, infrastructure, and human activity should interact only to the fidelity supported by the selected simulation scope. Every estimated value carries units, time, spatial extent, and source or model version.

### 5.6 Government, law, courts, and custody

| Entity | Primary key | Required attributes / rules | Data owner |
|---|---|---|---|
| GovernmentBody | government_body_id | jurisdiction_id, body type, authority source, status | Government simulation |
| Law | law_id | jurisdiction_id, citation/source, title, version, effective interval, status | Legal registry |
| Regulation | regulation_id | jurisdiction_id, enabling authority, source, version, effective interval | Legal registry |
| Policy | policy_id | issuing body, jurisdiction, scope, version, effective interval | Legal registry |
| LegalCase | legal_case_id | jurisdiction_id, case type, status, filing date, fictional/real marker | Justice simulation |
| CaseParty | case_party_id | legal_case_id, person_id/org_id, party role | Justice simulation |
| Hearing | hearing_id | legal_case_id, date/time, venue, procedure source | Justice simulation |
| CourtDecision | decision_id | legal_case_id, decision date, outcome, authority/source | Justice simulation |
| Appeal | appeal_id | legal_case_id, prior decision, filing date, status, outcome | Justice simulation |
| CustodyEvent | custody_event_id | legal_case_id, person_id, event type, authority/source, dates | Justice simulation |
| OversightReview | oversight_review_id | institution/case ref, reviewer, findings, remedy, dates | Oversight service |
| RehabilitationProgram | rehabilitation_program_id | provider, jurisdiction, eligibility, program version | Reentry service |
| ReentryPlan | reentry_plan_id | person_id, goals, services, housing/work/education links, status | Reentry service |

Real-world law must be sourced, dated, jurisdiction-specific, and reviewed before use. Fictional rules must be clearly labeled fictional. Justice narratives should support due process, rights, evidence, appeal, oversight, correction of error, rehabilitation, and reentry. Do not model or teach prison escape or real-world evasion procedures.

### 5.7 Incidents, response, and humanitarian recovery

| Entity | Primary key | Required attributes / rules | Data owner |
|---|---|---|---|
| Incident | incident_id | incident type, footprint, severity model, status, occurred_at | Incident service |
| Alert | alert_id | incident_id, audience, channel, issued_at, approved message | Public information |
| SituationAssessment | assessment_id | incident_id, time, needs, confidence, source | Response coordination |
| ResponseOrganization | response_org_id | organization_id, capability profile, jurisdiction | Response service |
| ResponderQualification | qualification_id | person/responder ref, qualification type, issuer, validity | Response service |
| Dispatch | dispatch_id | incident_id, response_org_id, assigned resources, status | Response service |
| Resource | resource_id | resource type, quantity/unit, availability, location | Logistics service |
| Shelter | shelter_id | place_id, capacity, accessibility, operating status | Humanitarian service |
| HumanitarianNeed | need_id | incident_id, need type, priority, location, privacy class | Humanitarian service |
| AidDelivery | aid_delivery_id | need_id, resource, recipient scope, time, outcome | Humanitarian service |
| RecoveryAction | recovery_action_id | incident_id, action type, owner organization, status, dependencies | Recovery service |
| AfterActionReview | review_id | incident_id, findings, evidence, lessons, approval | Governance service |
| RebuildPlan | rebuild_plan_id | place/asset refs, priorities, funding assumptions, status | Recovery service |

The incident lifecycle covers detection, public information, assessment, coordination, humanitarian assistance, reunification, essential-service restoration, recovery, accountability, and long-term consequences. For fictional national emergencies, keep the model focused on civilian protection and recovery—not operational attack design or execution.

### 5.8 Story, canon, media, and rights

| Entity | Primary key | Required attributes / rules | Data owner |
|---|---|---|---|
| StoryArc | story_arc_id | era, theme, status, continuity scope | Franchise office |
| Film | film_id | story_arc_id, title, planned/released status, rights refs | Franchise office |
| Episode | episode_id | film/series ref, sequence, planned air window, release status | Franchise office |
| Scene | scene_id | episode_id, order, location, character refs, continuity refs | Story system |
| CanonFact | canon_fact_id | fact, source event/asset, approval state, effective chronology | Canon registry |
| CharacterArc | character_arc_id | character_id, story_arc_id, start/end state, approvals | Story system |
| ContinuityLink | continuity_link_id | source fact/scene, target fact/scene, link type | Canon registry |
| SimilarityReview | similarity_review_id | candidate work, comparison corpus/version, findings, reviewer | Editorial QA |
| SourceAsset | source_asset_id | creator, original digest, source location ref, rights state | Asset registry |
| AssetDerivative | derivative_id | source_asset_id/version, transformation, digest, approval | Asset registry |
| RightsRecord | rights_record_id | creator/rights holder, license/permission basis, scope, territory, term | Rights registry |
| ApprovalRecord | approval_id | subject ref, approver, decision, scope, timestamp | Governance service |

The Commander's approved original photograph must be registered as a protected source asset with verified provenance and owner-controlled approval. Derivatives must point to the exact source version and carry their own digest. No derivative can silently replace the source.

A century-scale franchise is supported by a durable story bible, chronology, character and location registries, rights records, canon ledger, and similarity review. Repetition cannot honestly be guaranteed to be zero; the editorial system should detect similarity and require meaningful new circumstances, consequences, and perspectives.

### 5.9 Provenance, change, and recovery

| Entity | Primary key | Required attributes / rules | Data owner |
|---|---|---|---|
| ProvenanceRecord | provenance_id | source kind/ref, creator/service, timestamp, method, confidence | Governance |
| ChangeRecord | change_id | target entity/id, before/after digest, reason, author, commit/ref | Change control |
| ApprovalRecord | approval_id | target, authority, decision, scope, evidence | Governance |
| RecoveryCandidate | recovery_candidate_id | candidate source, original claim, digest, acquisition evidence, status | Recovery |
| VersionRecord | version_id | artifact identity, version, digest, parent version, source commit | Release control |
| MigrationRecord | migration_id | schema version, pre/postconditions, backup, result, rollback/repair | Data engineering |
| TestEvidence | test_evidence_id | test ID, target version, environment, result, artifact/log refs | QA |

Recovery sequence: acquire the candidate without modifying it; compute and record a digest; preserve an untouched copy; verify provenance; compare byte-level and semantic differences; record conflicts; request owner decision where needed; integrate only supported content through a new traceable change. V63/R2 and pre-November 9 materials remain unrecovered until the actual originals are located and authenticated.

## 6. Relationship map (logical cardinalities)

- World 1—many Regions, Characters, SimulationAgents, and SpatialCells.
- Region 1—many Places; Region may have one parent Region.
- Place many—many Jurisdictions through time-bounded PlaceJurisdiction.
- Place 1—many Buildings, RoadSegments, Habitats, Shelters, and EnvironmentalEvents.
- Account 1—zero/one PlayerProfile; PlayerProfile 1—many Characters.
- Character 1—many CharacterIdentityVersions and CharacterArcs.
- Person many—many Households, Organizations, Skills, and EducationPrograms through explicit membership/participation entities.
- Jurisdiction 1—many Laws, Regulations, Policies, GovernmentBodies, and LegalCases.
- LegalCase 1—many Hearings, Decisions, Appeals, and CustodyEvents.
- Incident 1—many Alerts, Assessments, Dispatches, HumanitarianNeeds, RecoveryActions, and AfterActionReviews.
- ResponseOrganization many—many Incidents through Dispatch.
- RoadSegment 1—many Lanes; Lane many—many Lanes through LaneConnection.
- Building and UtilityNetwork many—many dependencies through a dedicated AssetDependency relation (to be added in physical design).
- StoryArc 1—many Films/Episodes; Episode 1—many Scenes.
- SourceAsset 1—many AssetDerivatives; each derivative references exactly one source version.
- Every consequential record may have many ProvenanceRecords, ChangeRecords, ApprovalRecords, and TestEvidence entries.

Use explicit join entities for all many-to-many relations. Where membership, authority, rights, or law can change, record validity intervals.

## 7. Additional cross-domain relations required in physical design

Before implementation, add and constrain:
- AssetDependency(dependent_asset_ref, prerequisite_asset_ref, dependency_type, valid interval).
- IncidentImpact(incident_id, affected_entity_ref, impact_type, severity, start/end).
- PersonRelationship(person_id_a, person_id_b, relationship_type, valid interval, privacy class).
- CanonReference(canon_fact_id, source_event_id/scene_id, evidence role).
- ResourceAssignment(dispatch_id, resource_id, quantity, start/end, release state).
- JurisdictionSource(jurisdiction_id, authoritative source, verification date, reviewer).
- LocalizedText(entity_ref, locale, field_key, text, approval state).
- DirectionalCoverageResult(scope_ref, direction/volume, result, evidence, build/version).

Polymorphic references must be implemented with integrity controls (typed reference tables, foreign-key-safe association tables, or another explicitly reviewed design). Do not use unconstrained text IDs as a substitute for referential integrity.

## 8. Privacy and access classification

| Class | Examples | Default access |
|---|---|---|
| Public | Approved public world facts, published canon, public locations | Public read; controlled write |
| Player-private | Player settings, private saves, private messages | Player and narrowly authorized services |
| Restricted | Moderation cases, account-security events, private support cases | Named authorized roles only |
| Sensitive-operational | Signing metadata, recovery credentials, security response details | Minimal security/release custodians; never public |

Do not store passwords, private signing keys, recovery codes, or access tokens in world tables or source control. Encrypt protected data, minimize collection, define retention and deletion/anonymization policy, and redact logs. AI services receive only the data required for their task.

## 9. Integrity and lifecycle rules

- Enforce foreign keys, unique constraints, date ordering, enumerated status values, and valid geometry.
- Do not cascade-delete authoritative history. Prefer restricted deletion, tombstones, or privacy-approved anonymization.
- Prevent overlapping active versions where the domain requires one authoritative version.
- Make every consequential status transition explicit and auditable.
- Use transactions for state changes that must succeed together; use an outbox or equivalent reliable delivery pattern for cross-service events.
- Make retries idempotent.
- Store event occurrence time separately from record creation time.
- Keep derived projections rebuildable from authoritative records and event history.
- Maintain source version and model/rule version for generated or simulated outputs.

## 10. Migration and restoration acceptance gates

Every migration must include:
1. Unique migration ID and source commit.
2. Declared preconditions and postconditions.
3. Untouched pre-migration backup and verified restore path.
4. Repeat-safe execution or reliable detection of prior completion.
5. Production-like test copy.
6. Row-count, foreign-key, uniqueness, geometry, chronology, and critical-query checks.
7. Rollback or forward-repair procedure.
8. Evidence record and owner-approved release gate.

A backup is not proven until restoration has been executed and checked. Recovery objectives must be measured and approved, not guessed.

## 11. Initial query and index hypotheses

These are hypotheses to measure, not automatic index mandates:
- World + spatial cell + time for nearby active simulation.
- Place + effective interval for jurisdiction lookup.
- Incident + occurred_at/status for response chronology.
- Person + valid interval for household, work, and education history.
- LegalCase + jurisdiction + filing/status for case progression.
- RoadSegment/Lane geometry and LaneConnection keys for traffic routing.
- SourceAsset + digest and derivative lineage for provenance checks.
- CanonFact + chronology/story arc for continuity review.

Measure representative reads and writes, query plans, index maintenance cost, and storage growth before finalizing indexes.

## 12. Database verification scenarios

1. Reject duplicate immutable IDs and invalid foreign keys.
2. Reject overlapping active law versions in the same scope where prohibited.
3. Return the correct law for a place and date using PlaceJurisdiction and effective intervals.
4. Preserve both event occurrence time and later recording time.
5. Keep private account contact data inaccessible to public character and narrative queries.
6. Rebuild a derived read model from authoritative data without loss.
7. Retry a delivered event without duplicating aid, dispatch, or financial/resource effects.
8. Correct an erroneous incident assessment without deleting the original audit trail.
9. Reconstruct an asset's source-to-derivative lineage and verify every digest.
10. Prove that the Commander source asset cannot be replaced by an unapproved derivative.
11. Restore a backup into an isolated environment and pass integrity checks.
12. Run the same bounded simulation input twice and compare deterministic outputs where determinism is required.
13. Validate spatial geometry, coordinate metadata, and north/south/east/west/above/below coverage records.
14. Confirm that fictional legal rules are labeled and real law records include jurisdiction, citation, effective period, and review evidence.
15. Verify that migration failure leaves the pre-migration source recoverable.

## 13. Acceptance status and next steps

**Current status:** logical model drafted. No schema, database, migrations, production data, or executable simulation is claimed to exist from this document alone.

Next engineering sequence:
1. Review this logical model against all existing project drafts and owner directives.
2. Resolve open domain decisions and the first playable-world boundary.
3. Produce a versioned ER diagram and full field-level data dictionary.
4. Convert the approved subset into database-neutral schema definitions.
5. Select a database only after a small workload prototype and device/server architecture decision.
6. Implement migrations and automated integrity tests on a disposable test dataset.
7. Run restoration, privacy, authorization, and performance tests.
8. Record evidence and obtain owner approval before integration into a release branch.

## 14. Owner authority

This document is a working engineering proposal. The project owner retains final authority. No proposed entity, field, legal rule, story fact, simulation behavior, or implementation choice becomes final canon or production policy merely by appearing here.
