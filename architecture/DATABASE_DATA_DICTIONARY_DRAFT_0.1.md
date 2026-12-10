# FIVE-MILE GHOST — Conceptual Data Dictionary
**Status:** Draft 0.1 — additive specification; not implemented, migrated, or tested.  
**Authority:** The project owner retains final authority over all project decisions.  
**Scope:** ChatGPT and GitHub working materials only.  
**Preservation:** This document supplements Database Analysis Draft 0.2. It does not replace, overwrite, or authenticate any historical V-series source, including V63/R2.

## 1. Purpose and design boundary

This dictionary converts the conceptual database domains into explicit record contracts that can later be reviewed, mapped to a selected database, and tested. It is intentionally technology-neutral. It does not select a database engine, game engine, hosting provider, first region, jurisdiction, or production scale.

The authoritative data model must distinguish:
- persistent facts from temporary presentation effects;
- real-account security data from fictional in-world identity;
- observed facts from simulated, generated, proposed, and owner-approved facts;
- event time from record time;
- fictional law from researched real-world law;
- source originals from derivatives and rewrites;
- story canon from mutable simulation state.

## 2. Universal record conventions

Use these conventions where applicable; do not force irrelevant fields onto every record.

| Field | Type / rule | Meaning |
|---|---|---|
| id | Immutable UUID or equivalent stable identifier | Primary identity; never recycle |
| schema_version | Versioned string/integer | Record contract version |
| status | Controlled vocabulary | Proposed, active, suspended, retired, corrected, tombstoned |
| created_at | UTC timestamp | When this record was stored |
| updated_at | UTC timestamp | Most recent permitted update |
| valid_from / valid_to | UTC or domain-defined interval | When the fact applies in the represented world |
| occurred_at | UTC timestamp or domain time | When the represented event happened |
| source_kind | Controlled vocabulary | Owner, player, external source, simulation, AI proposal, system |
| source_ref | Stable reference | Origin/evidence identifier |
| approval_state | Controlled vocabulary | Not required, pending, approved, rejected, revoked |
| approved_by | Authority reference, nullable | Approving actor or process |
| jurisdiction_id | Stable reference, nullable | Legal/policy scope where applicable |
| privacy_class | Controlled vocabulary | Public, player-private, restricted, secret |
| correlation_id | Stable identifier | Connects related operations across services |
| idempotency_key | Unique within operation scope | Prevents retry duplication |
| change_reason | Required for consequential correction | Why a record changed |
| supersedes_id | Nullable stable reference | Explicit replacement/correction lineage |

All timestamps must state their time standard. All distances, speeds, weights, temperatures, and coordinates must declare units and coordinate reference. Do not silently mix local time, UTC, game time, and legal effective time.

## 3. Identity, authority, and protected assets

| Entity | Minimum fields | Key relationships / rules |
|---|---|---|
| Account | id, auth_provider_ref, account_status, created_at | Restricted boundary; never expose credentials |
| PlayerProfile | id, account_id, display_preferences, consent_state | One account may own profiles only under approved policy |
| Character | id, world_id, character_status, created_at | Separate from Account; stable identity |
| CharacterIdentityVersion | id, character_id, version, approved_asset_refs, valid_from, valid_to | Append new versions; preserve approved prior versions |
| RoleAssignment | id, subject_id, role_id, scope_ref, valid_from, valid_to | Time-bounded least-privilege authority |
| ConsentRecord | id, account_id, purpose, decision, recorded_at, policy_version | Purpose-specific, auditable consent |
| ProtectedAsset | id, asset_kind, original_digest, source_ref, rights_ref, approval_ref, preservation_state | Originals immutable; derivatives are separate records |
| AssetDerivative | id, source_asset_id, derivative_digest, transformation, approval_ref | Must point to exact source version; never masquerade as original |
| ApprovalRecord | id, subject_type, subject_id, decision, approver_ref, decision_at, evidence_ref | Explicit owner approval for reserved decisions |

**Commander identity rule:** the owner-approved Commander photograph and identity are protected authoritative references. Preserve the original bytes and provenance. No replacement or recasting before owner-authorized retirement. Any crop, render, animation, or other derivative must have its own identity, digest, provenance, and approval. Do not infer or fabricate the original image if it is not available in the current evidence set.

## 4. World geography and 360-degree coverage

| Entity | Minimum fields | Key relationships / rules |
|---|---|---|
| World | id, world_version, simulation_time, status | Root scope for world records |
| Region | id, world_id, parent_region_id, bounds_ref, coordinate_system_id | Hierarchical; bounded for testing |
| Place | id, region_id, place_kind, geometry_ref, name_ref | Buildings, roads, habitats and facilities attach to places |
| SpatialCell | id, region_id, cell_key, bounds_ref, lod_level | Stable partition key; boundaries must be deterministic |
| CoordinateSystem | id, authority, reference_code, units, axis_order | Never assume coordinate semantics |
| Jurisdiction | id, parent_id, jurisdiction_kind, official_name, valid_from, valid_to | Legal authority has explicit geographic and temporal scope |
| DirectionalCoverageCheck | id, region_id, test_version, sector_set, resolution, result, evidence_ref | Records tested north/south/east/west and intermediate sectors |

Directional QA must inspect more than camera orientation. It must check terrain, elevation, indoor/outdoor transitions, road and lane connectivity, building entrances, accessible routes, utilities, water, vegetation, habitats, jurisdiction boundaries, streaming edges, collision, and save/reload continuity. A pass applies only to the recorded region, resolution, and test version; it is not proof that the whole world is complete.

## 5. People, households, careers, and organizations

| Entity | Minimum fields | Key relationships / rules |
|---|---|---|
| Person | id, world_id, person_status, life_stage, origin_ref, history_ref | Fictional individual; no stereotype-based assignment |
| Household | id, place_id, household_status | Membership is time-bounded |
| HouseholdMembership | id, household_id, person_id, role_ref, valid_from, valid_to | Explicit many-to-many history |
| Organization | id, jurisdiction_id, organization_kind, status | Employer, agency, school, nonprofit, company, etc. |
| Relationship | id, person_a_id, person_b_id, relationship_kind, valid_from, valid_to | Consent- and context-aware fictional relationships |
| Occupation | id, occupation_code, description_ref, jurisdiction_id | Localized and versioned |
| Skill | id, skill_code, description_ref | Skills are acquired or assessed, not assigned by stereotype |
| Qualification | id, person_id, qualification_kind, issuer_ref, status, earned_at | Evidence-based eligibility |
| CareerRecord | id, person_id, organization_id, occupation_id, start_at, end_at, reason_ref | Career changes preserve history |
| EducationProgram | id, provider_id, learning_objectives_ref, audience_ref, version | Experiential learning; not necessarily formal schooling |

People should have individual motivations, needs, relationships, strengths, limitations, and changing circumstances. Career opportunities depend on relevant skills, qualifications, experience, choices, access, and local conditions. Do not assign destiny from appearance, nationality, culture, or other stereotypes.

## 6. Environment, animals, buildings, and infrastructure

| Entity | Minimum fields | Key relationships / rules |
|---|---|---|
| Species | id, taxonomy_ref, habitat_requirements_ref, conservation_state | Reference data with source/version |
| Animal | id, species_id, habitat_id, condition_state, behavior_profile_ref | Welfare and habitat constraints |
| Plant | id, species_id, place_id, growth_state | Seasonal and ecological rules |
| Tree | id, plant_id, geometry_ref, health_state, structural_state | Wind effects bounded by simulation model |
| Habitat | id, place_id, habitat_kind, capacity_model_ref, condition_state | Supports species and ecosystem links |
| WeatherState | id, region_id, observed_or_simulated, time_window, model_version, values_ref | Distinguish observed from simulated |
| WindField | id, region_id, time_window, vector_field_ref, model_version | Units, bounds, and confidence required |
| WaterSystem | id, geometry_ref, water_state, quality_state, source_ref | Hydrology and infrastructure relationships |
| Building | id, place_id, building_kind, occupancy_state, accessibility_profile_ref, condition_state | Lifecycle, safety, and accessibility |
| RoadSegment | id, place_id, geometry_ref, lane_set_ref, surface_state, speed_rule_ref | Connects to intersections and routes |
| Lane | id, road_segment_id, direction, lane_kind, status | Traffic rules are jurisdiction/version scoped |
| Intersection | id, place_id, connected_lane_refs, control_kind, geometry_ref | Conflict and priority rules explicit |
| UtilityNetwork | id, service_kind, coverage_ref, condition_state | Dependencies and outage propagation |
| Facility | id, place_id, facility_kind, service_capacity_ref, accessibility_profile_ref | Public services and response functions |
| MaintenanceEvent | id, asset_id, work_kind, status, occurred_at, completion_at | Links condition, outage, repair, and service restoration |

Visual effects must not silently alter authoritative facts. Wind may affect foliage, loose objects, visibility, or other modeled entities only where a documented rule permits it. Environmental changes need bounded spatial and temporal scope, source/model version, and confidence where estimates are used.

## 7. Traffic and mobility records

| Entity | Minimum fields | Key relationships / rules |
|---|---|---|
| TrafficRuleSet | id, jurisdiction_id, version, effective_from, effective_to, source_ref | Versioned legal or fictional rules |
| Vehicle | id, vehicle_kind, dimensions_ref, capability_ref, status | Physical limits are explicit |
| DriverAgent | id, control_kind, behavior_profile_ref, qualification_ref | Player, AI, or scripted agent distinguished |
| Route | id, origin_place_id, destination_place_id, route_version | Uses connected road segments |
| TrafficEvent | id, intersection_id, event_kind, occurred_at, participants_ref, outcome_ref | Auditable event history |
| MergeDecision | id, lane_id, vehicle_id, decision_state, rule_version, safety_constraints_ref | Deterministic, testable, non-discriminatory |

Merging traffic is written behavior, not an informal visual convention. Define lane connectivity, right-of-way, signaling, speed and gap constraints, yielding, emergency-vehicle handling, pedestrian/cyclist priority, and safe fallback behavior under a jurisdiction-specific rule version. Tests must include congestion, simultaneous arrivals, lane closures, weather limits, accessibility crossings, and conflicting inputs. Never rely on a single hard-coded “always merge” rule.

## 8. Government, law, justice, and reentry

| Entity | Minimum fields | Key relationships / rules |
|---|---|---|
| GovernmentBody | id, jurisdiction_id, body_kind, authority_source_ref, valid_from, valid_to | Authority and scope explicit |
| Law | id, jurisdiction_id, issuing_authority_id, citation, version, published_at, effective_from, effective_to, supersedes_id, source_ref | Real law requires current sourced review; fictional law labeled |
| Regulation | id, law_id, version, effective_period, text_ref | Cannot exceed parent authority |
| Court | id, jurisdiction_id, court_level, authority_ref | Court jurisdiction explicit |
| Case | id, jurisdiction_id, court_id, case_kind, status, opened_at, closed_at | Due-process lifecycle |
| Hearing | id, case_id, hearing_kind, scheduled_at, outcome_ref | Ordered and auditable |
| Decision | id, case_id, authority_ref, decision_at, reasons_ref, appeal_deadline | Supports review and appeal |
| Appeal | id, case_id, decision_id, filed_at, status, outcome_ref | Correction pathway |
| CustodyEvent | id, person_id, legal_basis_ref, facility_id, start_at, end_at, status | Legal authority and review required |
| OversightReview | id, subject_ref, reviewer_ref, findings_ref, decision_at | Independent accountability where applicable |
| RehabilitationProgram | id, provider_id, eligibility_ref, learning_or_support_goals_ref | Voluntary/legally appropriate safeguards |
| ReentryPlan | id, person_id, housing_ref, education_ref, employment_ref, support_ref, status | Future opportunities and continuity |

Crime and prison stories must show due process, evidence, hearings, appeals, oversight, possible error, accountability, rehabilitation, family impact, education, and reentry. The system must not provide practical instructions for escaping custody, evading law enforcement, or committing violence. Real-world laws must be dated, jurisdiction-specific, sourced, and reviewed before being represented as accurate.

## 9. Catastrophe, response, humanitarian aid, and recovery

| Entity | Minimum fields | Key relationships / rules |
|---|---|---|
| Hazard | id, hazard_kind, model_version, bounded_effects_ref | Fictional or simulated hazard |
| Incident | id, region_id, hazard_id, severity, start_at, status, assessment_ref | Affects people, places, and services |
| Alert | id, incident_id, audience_ref, issued_at, message_ref, status | Source and approval required |
| SituationAssessment | id, incident_id, assessed_at, author_ref, confidence, needs_ref | Uncertainty remains visible |
| ResponseOrganization | id, jurisdiction_id, capabilities_ref, status | Roles and authority bounded |
| Responder | id, organization_id, qualification_refs, availability_state | Capability and duty limits |
| Dispatch | id, incident_id, organization_id, resource_refs, assigned_at, status | Idempotent assignment |
| Resource | id, resource_kind, location_ref, quantity, availability_state | Inventory and allocation |
| Shelter | id, place_id, capacity, accessibility_profile_ref, operating_state | Capacity and needs tracked |
| HumanitarianNeed | id, incident_id, person_or_group_ref, need_kind, priority, status | Privacy-protective |
| AidDelivery | id, need_id, resource_id, quantity, delivered_at, receipt_ref | Retry-safe; no duplicate delivery |
| ServiceRestoration | id, service_ref, affected_area_ref, restored_at, verification_ref | Verified restoration state |
| FamilyReunification | id, authorized_case_ref, status, consent_ref, completed_at | Privacy and safeguarding |
| RecoveryAction | id, incident_id, action_kind, owner_ref, start_at, completion_at, evidence_ref | Long-term consequence record |
| AfterActionReview | id, incident_id, reviewers_ref, findings_ref, lessons_ref | Learning and accountability |
| RebuildPlan | id, region_id, priority_ref, dependency_ref, approval_ref, status | Sequenced recovery |

The missile-catastrophe film may portray a hostile threat, national disruption, loss, fear, evacuation, separation, and the Ghost team's humanitarian recovery work. Keep it focused on civilian protection, emergency coordination, lawful accountability, reunification, aid, and rebuilding. Do not model launch procedures, targeting, weapon employment, or attack planning. The dramatic point is that people and institutions cooperate so communities can continue, even after grief and irreversible loss.

## 10. Story, film, canon, and weekly release continuity

| Entity | Minimum fields | Key relationships / rules |
|---|---|---|
| StoryArc | id, theme_ref, chronology_range, status | Long-range narrative purpose |
| Film | id, title_ref, era_ref, content_rating, rights_ref, status | One work may contain episodes |
| Episode | id, film_or_series_id, sequence_no, first_run_target, repeat_target, status | Schedule fields are targets until booked |
| Scene | id, episode_id, location_id, chronology_time, scene_purpose_ref | Continuity linked |
| CharacterArc | id, character_id, story_arc_id, start_state_ref, end_state_ref | Must respect approved character history |
| CanonFact | id, fact_ref, approval_state, approver_ref, valid_time, evidence_ref | No AI output silently becomes canon |
| ContinuityLink | id, source_work_id, target_work_id, link_kind, explanation_ref | Chronology and causal links |
| SimilarityReview | id, work_id, comparison_set_ref, dimensions_ref, findings_ref, reviewer_ref | Reduces repetition; cannot guarantee none |
| ContentRating | id, work_id, rating_system, rating_value, rationale_ref | No nudity or X-rated content per owner directive |
| RightsRecord | id, work_id, asset_id, creator_ref, permission_basis_ref, territory_ref, term_ref | Rights verified before production/distribution |

For a century-scale library, preserve a canon bible, event chronology, character histories, location and institution registries, rights records, content ratings, and prior-work comparison archive. Each new installment must have a distinct dramatic question and human perspective, materially advance or deepen the world, respect prior losses and memories, and pass similarity and rights review. One weekly first-run and one repeat on a different night are programming goals, not a booked schedule. No process can guarantee that a hundred years of stories will never share a theme or motif; the goal is to avoid recycled plots and unchanged outcomes.

## 11. Event envelope and cross-domain invariants

Every consequential event should carry:
- event_id, event_type, event_schema_version;
- occurred_at and recorded_at;
- world_id and region_id;
- actor_kind and actor_ref;
- source_kind, source_ref, and model_or_rule_version;
- correlation_id and idempotency_key;
- approval_state and approver_ref when approval is required;
- affected_entity_refs;
- before_state_ref and after_state_ref where safe and useful;
- privacy_class and evidence_ref.

Required invariants:
1. An event cannot affect an entity outside its authorized world and scope.
2. A retry with the same idempotency key cannot duplicate money, inventory, aid, custody, repair, or other consequential effects.
3. A legal rule applies only within its jurisdiction and effective interval.
4. A generated proposal cannot change authoritative state or canon without required approval.
5. A recovery action updates the same authoritative service/asset records that the incident affected.
6. An asset derivative always points to a specific preserved source version.
7. A character's account, in-world identity, and story identity remain separate.
8. Cross-region handoffs preserve event order, provenance, and deduplication.
9. A correction appends a traceable amendment; it does not erase history.
10. Cached or analytic data can be rebuilt from authoritative records and accepted events.

## 12. First validation suite — proposed, not run

| Test ID | Test | Expected evidence |
|---|---|---|
| DB-001 | Create stable IDs and required foreign keys | Constraint report; no orphan records |
| DB-002 | Query a law at dates before, during, and after its effective period | Correct version returned for each date |
| DB-003 | Submit duplicate incident/aid event with same idempotency key | One consequential effect only |
| DB-004 | Reject invalid coordinates, units, and geometry | Validation failure with clear reason |
| DB-005 | Update weather/wind in a bounded region | Only authorized entities in scope change |
| DB-006 | Simulate a lane merge under two conflicting arrivals | Deterministic safe outcome and trace |
| DB-007 | Change building condition and restore utility service | Linked outage, repair, and restoration history |
| DB-008 | Propose a canon fact without approval | No authoritative canon mutation |
| DB-009 | Correct an accepted event | Original remains; amendment is linked |
| DB-010 | Save, close, reload, and compare state | Matching authoritative state and integrity evidence |
| DB-011 | Migrate a copy and restore from backup | Repeatable migration and verified restore |
| DB-012 | Attempt unauthorized access to protected Commander asset | Denied action and audit evidence |
| DB-013 | Scan a bounded region north/south/east/west and boundary edges | Coverage report with exact tested bounds and gaps |
| DB-014 | Reconcile incident consequences across people, buildings, animals, trees, roads, and services | Cross-domain consistency report |
| DB-015 | Compare a proposed episode with prior canon | Similarity findings and human review record |

No test in this table is claimed to have run. Each becomes a pass only after reproducible evidence is attached.

## 13. Unresolved owner decisions — no assumptions

The following remain reserved for the project owner:
- first playable region and jurisdiction;
- game engine and database technology;
- which environmental interactions are simulated in the first slice;
- initial population and entity scale;
- first response-team education scenario;
- target concurrency, performance, offline behavior, and operating cost;
- privacy, retention, moderation, and approval policies;
- whether/when to create executable SQL migrations or a physical ERD;
- any production or broadcast schedule.

## 14. Next controlled sequence

1. Review this dictionary against Database Analysis Draft 0.2, the SMP, traffic rules, auxiliary register, and binary architecture.
2. Resolve duplicate or conflicting definitions in a new additive revision; preserve earlier drafts.
3. Produce a conceptual relationship diagram from these entity contracts.
4. Wait for owner selection of a bounded region and jurisdiction before writing executable schema.
5. Build migrations and tests only for the approved slice.
6. Record source hashes and provenance for every recovered historical candidate.
7. When an authenticated V63/R2 original is recovered, preserve it unchanged, verify its digest and origin, compare it with drafts, and integrate only supported material through a traceable change.

**Governing sequence: Preserve first. Verify second. Integrate third. Expand carefully. The project owner retains final authority.**
