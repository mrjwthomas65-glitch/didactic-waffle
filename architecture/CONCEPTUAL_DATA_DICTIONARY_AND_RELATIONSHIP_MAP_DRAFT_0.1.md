# FIVE-MILE GHOST — Conceptual Data Dictionary and Relationship Map
**Status:** Draft 0.1 — additive architecture work; not an approved physical schema, SQL implementation, or tested database.  
**Authority:** The project owner retains final authority over every project decision.  
**Parent basis:** Database Analysis Draft 0.2; SMP Draft 0.1; Auxiliary Systems Register Draft 0.1; Owner Directive Traceability Addendum Draft 0.1; Traffic and Mobility Rules Draft 0.1.  
**Preservation:** This document supplements existing drafts. It does not replace, authenticate, or overwrite any historical source or V-series artifact.

## 1. Purpose and boundary

This dictionary turns the conceptual database domains into a reviewable first-pass model. It identifies candidate entities, their responsibilities, key relationships, data-quality rules, and proof scenarios. It deliberately does not select a database vendor, engine, SQL dialect, hosting provider, game engine, first region, or jurisdiction. Those remain open for the project owner.

The database is the authoritative record and coordination foundation for bounded simulation services. It is not the entire simulation engine, renderer, AI model, media store, or film production system.

## 2. Modeling conventions

- Every entity receives an immutable, non-recycled primary identifier. Display names are not keys.
- Use explicit foreign keys for authoritative relationships and explicit join entities for many-to-many relationships.
- Separate real account identity from in-world character identity and from story/canon identity.
- Distinguish event time (when something happened in the world) from record time (when the system recorded it).
- Use effective-dated records for laws, permissions, memberships, assignments, and other facts that change over time.
- Store units, coordinate reference systems, and precision explicitly. Never mix degrees, meters, feet, or local grid systems without conversion metadata.
- Record provenance and approval state for consequential, generated, legal, identity, asset, and canon data.
- AI-generated content is untrusted until validated; it cannot grant itself permissions or silently change authoritative state.
- Keep private account information in a restricted security boundary. World-facing services receive only the minimum approved fields.
- Prefer append-only event history for consequential changes; correct by linked amendment or superseding event, not silent historical edits.
- Caches, search indexes, analytics projections, and rendered assets are rebuildable and must not become the only copy of authoritative facts.

## 3. Shared record envelope

Apply these fields where relevant; do not force irrelevant fields into every record.

| Field | Meaning |
|---|---|
| id | Immutable unique identifier |
| schema_version | Version of the record contract |
| status | Proposed, active, suspended, retired, corrected, or tombstoned |
| created_at / updated_at | System-recorded timestamps |
| valid_from / valid_to | Period during which a fact is effective in the world or jurisdiction |
| occurred_at | Time the represented event occurred |
| source_type / source_id | Origin of the record |
| created_by | Player, approved editor, or service identity |
| approval_state / approved_by | Review state and approving authority, when required |
| provenance_ref | Evidence or source reference |
| jurisdiction_id | Applicable legal/policy scope, when relevant |
| correlation_id | Connects related operations across systems |
| idempotency_key | Prevents duplicate effects from retries |
| privacy_classification | Access, retention, and disclosure handling |
| change_reason | Reason for amendment or state transition |

## 4. Candidate core entities and key fields

### A. Identity, access, and player separation

**Account**
- id, account_status, created_at, locale_preference, privacy_classification.
- Holds account-level identity and service relationship; does not contain public character biography.

**AuthenticationReference**
- id, account_id, provider_reference, credential_metadata_reference, created_at, revoked_at.
- Never store raw passwords, private keys, or reusable secrets in ordinary application records or GitHub.

**PlayerProfile**
- id, account_id, public_display_preferences, accessibility_preferences, consent_state.
- Expose only fields approved for player-facing use.

**Character**
- id, world_id, character_status, origin_type, created_at.
- An in-world identity, separate from the account that may control it.

**CharacterIdentityVersion**
- id, character_id, version_number, effective_from, effective_to, approved_asset_refs, approval_record_id.
- Protects continuity and provenance. The Commander’s approved photograph and identity remain fixed until retirement authorized by the project owner; no substitute or approximation is permitted.

**Role / Permission / RolePermission / AccountRole**
- Represent roles and their permitted actions as explicit records.
- Enforce authorization at the service boundary; a character title or generated dialogue never grants a permission.

**ConsentRecord**
- id, account_id, consent_type, purpose, granted_at, withdrawn_at, policy_version.
- Keep consent evidence auditable and separate from public game-world data.

### B. Geography, world, and spatial coverage

**World**
- id, world_version, simulation_time, world_status.

**Region**
- id, world_id, parent_region_id, region_type, name_key, boundary_geometry_ref, coordinate_system_id.

**Jurisdiction**
- id, jurisdiction_type, parent_jurisdiction_id, official_name_key, source_status.

**Place**
- id, region_id, place_type, name_key, geometry_ref, elevation_reference, accessibility_summary_ref.

**SpatialCell**
- id, world_id, cell_scheme, cell_key, level_of_detail, boundary_ref.

**PlaceJurisdiction**
- id, place_id, jurisdiction_id, valid_from, valid_to, authority_scope.
- Allows boundaries and governing authority to change over time without rewriting history.

**DirectionalCoverageCheck**
- id, region_id, coverage_version, tested_sector, tested_at, test_result, missing_items_ref, evidence_ref.
- A north/south/east/west scan is a test of a defined region, resolution, and layer set; it is not proof that the entire planet is complete.

### C. People, households, community, education, and careers

**Person**
- id, world_id, person_status, age_band_or_life_stage, public_identity_ref.
- Fictional person data must be respectful and non-stereotyped. Avoid unnecessary sensitive attributes.

**Household**
- id, place_id, household_status, occupancy_period_ref.

**HouseholdMembership**
- id, household_id, person_id, relationship_label, valid_from, valid_to.
- A person may have changing household membership over time.

**Community**
- id, place_id, community_type, name_key, service_context_ref.

**Organization**
- id, organization_type, jurisdiction_id, name_key, organization_status.

**PersonOrganizationMembership**
- id, person_id, organization_id, role_id, valid_from, valid_to.

**Occupation / Skill / Qualification**
- Store occupation definitions, skill requirements, and verifiable qualification references separately.

**CareerPath**
- id, person_id, occupation_id, stage, experience_summary_ref, qualification_refs, opportunity_context_ref, valid_from, valid_to.
- Career progression depends on relevant experience, qualifications, decisions, opportunity, and local conditions—not stereotypes or predetermined destiny.

**EducationProgram / Enrollment / Completion**
- Record program objectives, eligibility, enrollment, completion, and evidence. Response-team education should be experiential and appropriate to the selected audience.

### D. Environment, weather, wind, animals, and plants

**Species**
- id, species_type, taxonomy_reference, habitat_requirements_ref, provenance_ref.

**Animal**
- id, species_id, habitat_id, life_state, position_ref, simulation_profile_version.

**Plant**
- id, species_id, habitat_id, growth_state, position_ref, simulation_profile_version.

**Tree**
- id, plant_id, structural_state, canopy_profile_ref, condition_history_ref.

**Habitat / Ecosystem**
- id, place_id, habitat_type, season_state, resource_state_ref.

**WeatherState**
- id, region_id, observed_or_simulated_at, weather_profile_version, temperature_value, precipitation_value, visibility_value, quality_flag.

**WindField**
- id, region_id, observed_or_simulated_at, vector_reference, unit, height_reference, model_version, quality_flag.

**EnvironmentalObservation**
- id, subject_ref, observed_at, source_type, value, unit, confidence_or_quality, provenance_ref.

**EcologicalEvent**
- id, event_type, place_id, occurred_at, affected_species_refs, impact_summary_ref, recovery_state.

Visual effects must not invent authoritative environmental facts. Wind, weather, water, trees, animals, habitats, and human activity interact only through documented bounded rules and measurable simulation behavior.

### E. Buildings, roads, traffic, and utilities

**Building**
- id, place_id, building_type, occupancy_state, accessibility_profile_ref, condition_state, lifecycle_state.

**BuildingComponent**
- id, building_id, component_type, condition_state, maintenance_interval_ref.

**RoadSegment**
- id, place_id, geometry_ref, road_class, jurisdiction_id, surface_state, lifecycle_state.

**Lane**
- id, road_segment_id, lane_type, direction, permitted_use, speed_rule_ref, lane_state.

**LaneConnection**
- id, from_lane_id, to_lane_id, connection_type, geometry_ref, legal_rule_ref.

**Intersection**
- id, place_id, geometry_ref, control_type, jurisdiction_id.

**TrafficSignal**
- id, intersection_id, signal_plan_ref, operational_state, effective_period_ref.

**Vehicle**
- id, vehicle_type, dimensions_ref, mobility_state, simulation_profile_version.

**DriverAgent**
- id, vehicle_id, driving_policy_version, capability_profile_ref.
- Driving policies must be testable and jurisdiction-aware.

**TrafficEvent**
- id, event_type, place_id, occurred_at, affected_road_refs, impact_state, response_ref.

**UtilityNetwork / UtilityNode / UtilityLink**
- Model dependencies, capacity, service state, outage, repair, and restoration. Keep topology explicit.

**MaintenanceWorkOrder / AssetCondition / Outage / RepairEvent**
- Preserve condition history and traceable work, not just a current visual damage state.

Merging traffic remains a written, configurable rule set tied to lane geometry, safe gaps, road conditions, and the applicable jurisdiction. Do not encode one universal merge or right-of-way rule for all places.

### F. Government, law, courts, custody, and reentry

**GovernmentBody**
- id, jurisdiction_id, body_type, authority_source_ref, status.

**Law**
- id, jurisdiction_id, issuing_authority_id, citation_or_source_ref, version, published_at, effective_from, effective_to, supersedes_law_id, fictional_or_real_status, review_status.

**Policy / Regulation**
- id, jurisdiction_id, issuing_authority_id, source_ref, version, effective_period, review_status.

**Court**
- id, jurisdiction_id, court_type, authority_source_ref.

**Case**
- id, jurisdiction_id, court_id, case_type, case_status, opened_at, closed_at.

**Hearing / Decision / Appeal**
- Each has its own immutable id, case_id, event date, issuing authority, evidence reference, status, and correction/supersession link.

**CustodyEvent**
- id, person_id, case_id, jurisdiction_id, event_type, occurred_at, authority_ref, review_status.
- Records events without assuming guilt from arrest or custody.

**RehabilitationProgram / ReentryPlan**
- id, person_id, jurisdiction_id, program_ref, goals, support_services_ref, status, effective_period.
- Support lawful review, education, rehabilitation, family connection, and future careers. Do not model prison escape or evasion as an instructional mechanic.

Every real-law representation requires a dated, jurisdiction-specific source and appropriate review. Fictional laws must be labeled fictional.

### G. Incidents, response, humanitarian aid, and recovery

**Incident**
- id, incident_type, place_id, occurred_at, reported_at, severity, status, source_ref.

**Hazard / Alert / SituationAssessment**
- Keep hazard classification, public warning, uncertainty, assessment version, and evidence separate.

**Dispatch**
- id, incident_id, response_organization_id, dispatch_time, priority, status.

**ResponseOrganization**
- id, organization_type, jurisdiction_id, authority_ref, status.

**Responder / Qualification**
- A responder assignment must reference a person or approved agent and the relevant qualification evidence.

**Resource**
- id, resource_type, availability_state, location_ref, capacity_unit, condition_state.

**DispatchAssignment**
- id, dispatch_id, responder_id_or_resource_id, assigned_at, released_at, assignment_status.

**Shelter / MedicalAidEvent / HumanitarianNeed / AidDelivery**
- Track capacity, accessibility, need assessment, delivery, receipt, and follow-up with privacy controls.

**RecoveryAction / RebuildPlan / AfterActionReview**
- Record service restoration, responsible organization, milestones, unresolved needs, lessons, and lasting consequences.

For catastrophic fictional stories, focus system records on civilian protection, public information, coordination, humanitarian logistics, reunification, essential-service continuity, recovery, and lawful accountability—not operational attack instructions.

### H. Narrative, canon, and franchise continuity

**StoryArc / Film / Episode / Scene**
- Store chronology, unique premise, setting, character participation, content rating, rights references, and continuity status.

**CanonFact**
- id, fact_type, fact_value_ref, source_event_id, approval_record_id, effective_story_time, status.
- No generated output becomes canon without owner-approved governance.

**WorldEvent**
- id, event_type, occurred_at, affected_entity_refs, source_event_ref, persistence_state.

**PlayerChoice / Consequence**
- Record meaningful choices and their approved, bounded consequences.

**ContinuityLink**
- Connects a story fact, character arc, episode, film, or world event to related prior material.

**SimilarityReview**
- id, candidate_story_id, compared_work_refs, dimensions_compared, reviewer, result, unresolved_overlap.
- Similarity review helps reduce repetition; it cannot guarantee zero repetition over a century.

**ContentRating / RightsRecord**
- Track suitability, content boundaries, creator, permission basis, territory, term, and permitted uses. No nudity, partial nudity, or X-rated content.

### I. Assets, recovery, and evidence

**SourceAsset**
- id, original_filename, creator_ref, received_at, original_digest, provenance_ref, rights_record_id, approval_state, storage_reference.

**AssetDerivative**
- id, source_asset_id, source_version, derivative_type, derivative_digest, transformation_record, approval_record_id.

**VersionRecord / ChangeRecord**
- Record exact before/after references, author/service, timestamp, rationale, requirement, review, and commit.

**RecoveryCandidate**
- id, candidate_identity, claimed_version, origin, received_path, size, digest, evidence_confidence, verification_status, comparison_report_ref.

**EvidenceReference**
- id, evidence_type, location_reference, captured_at, digest, verification_method, limitations.

Originals remain byte-for-byte preserved. Rewrites have separate identities. An authenticated historic item is preserved and verified before any supported material is integrated into a rewrite.

## 5. Relationship map (conceptual)

- World 1—many Regions; Region 1—many Places and SpatialCells.
- Place many—many Jurisdictions through PlaceJurisdiction, each with an effective period.
- Account 1—many AuthenticationReferences and may control multiple PlayerProfiles/Characters subject to rules.
- Person many—many Households and Organizations through time-bounded membership records.
- Person many—many EducationPrograms and CareerPaths through enrollment and career records.
- Place 1—many Buildings, RoadSegments, Habitats, UtilityNodes, and environmental observations.
- RoadSegment 1—many Lanes; Lane many—many LaneConnections.
- Jurisdiction 1—many Laws, Policies, GovernmentBodies, Courts, and legal Cases.
- Case 1—many Hearings, Decisions, Appeals, and CustodyEvents.
- Incident 1—many Assessments, Alerts, Dispatches, AidDeliveries, and RecoveryActions.
- Dispatch many—many Responders and Resources through DispatchAssignment.
- Species 1—many Animals and Plants; Habitat 1—many organisms and environmental records.
- WorldEvent many—many StoryArcs, Films, Episodes, and Scenes through ContinuityLink.
- SourceAsset 1—many AssetDerivatives; every derivative identifies exactly one source version.
- CanonFact must link to its source evidence and approval record.

Use explicit join records for many-to-many relationships and validity intervals wherever membership, assignment, or authority changes over time.

## 6. Data integrity and transaction rules

1. Enforce primary keys, foreign keys, unique constraints, enumerated states, and date-order checks.
2. Reject invalid coordinate systems, malformed geometries, unknown units, and impossible spatial/time values.
3. Enforce one applicable legal version per defined jurisdiction/scope/time where the law model requires it.
4. Use transactions for changes that must succeed together.
5. Use an outbox or equivalent reliable event-publication pattern when database updates must propagate to other services.
6. Apply idempotency keys to aid delivery, dispatch assignment, payment/cost, custody, and other consequential operations.
7. Never cascade-delete a source asset, canon fact, legal event, or consequential history without an explicit, approved retention policy.
8. Use tombstones or linked corrections when removal would destroy auditability.
9. Keep analytics and caches rebuildable from authoritative records.
10. Treat uploaded content, player text, AI output, and imported files as untrusted input.

## 7. Required first-pass data-quality checks

- Orphaned foreign keys and missing referenced records.
- Duplicate stable IDs or issuer-scoped external identifiers.
- Invalid effective periods, overlapping active assignments, and impossible chronology.
- Missing provenance or approval on protected identity, legal, asset, and canon records.
- Inconsistent jurisdiction assignment for a place and event date.
- Geometry validity, coordinate reference mismatch, and missing units.
- Invalid lane connections, unreachable road segments, and conflicting traffic control.
- Environmental records without spatial/time scope or model version.
- Dispatches without valid responders/resources or qualification evidence.
- Aid deliveries duplicated by retries or missing receipt/need references.
- Derivatives without an authenticated source version and separate digest.
- Story facts without approval evidence or chronology conflicts.
- Private account data exposed to world-facing queries.
- AI-generated content attempting to modify permissions or authoritative records.

## 8. Cross-domain acceptance scenarios

These are proposed tests, not executed results.

**Scenario A — Ordinary community day**
- Load a bounded place with households, work, a school/public facility, roads, buildings, animals, trees, and weather.
- Verify identities, relationships, schedules, access permissions, and local jurisdiction.
- Save, reload, and compare authoritative state.

**Scenario B — Wind and weather change**
- Advance a bounded weather/wind state.
- Verify only documented effects on visibility, trees, road conditions, habitat, structures, and public services.
- Confirm visual rendering matches the authoritative state.

**Scenario C — Road merge and disruption**
- Simulate a lane merge under light, medium, and heavy traffic.
- Apply jurisdiction-specific right-of-way rules and changing gaps.
- Add a closure or weather change.
- Measure collisions, unsafe gaps, abrupt braking, deadlocks, throughput, and rule compliance.

**Scenario D — Community emergency and humanitarian recovery**
- Record an incident and affected places/entities.
- Issue public information, assessments, dispatches, and aid deliveries.
- Test retries for duplicate aid prevention.
- Restore an essential service and record long-term recovery.
- Verify family reunification and accessibility needs are represented without exposing private data.

**Scenario E — Law, custody, and future opportunity**
- Apply the correct law version for a fictional or reviewed jurisdiction and event date.
- Record a case, hearing, decision, appeal, and any custody transition as distinct events.
- Support oversight, rehabilitation, education, and reentry.
- Verify no arrest record automatically implies guilt and no gameplay teaches evasion or escape.

**Scenario F — Story continuity**
- Reference a world event in an episode and a later film.
- Require canon approval and preserve the source event.
- Verify chronology, character identity, loss/memory continuity, rating, rights, and similarity review.

**Scenario G — Original recovery and rewrite**
- Register an original candidate with exact digest, size, source, and confidence.
- Preserve it unchanged.
- Compare it to the rewrite and produce a traceable difference report.
- Integrate only verified, reviewed changes on a separate branch.

## 9. Security and privacy boundaries

- Separate account/authentication data from public world and narrative data.
- Enforce least privilege for players, services, editors, and administrators.
- Keep secrets and signing keys outside GitHub source files.
- Encrypt sensitive data and backups under an approved key-management process.
- Redact personal information and secrets from telemetry and diagnostics.
- Define retention, deletion, and anonymization rules before production.
- Require owner-approved review for protected identity, legal, safety, canon, and release changes.
- Log privileged access and high-impact record changes.
- Require human review for consequential AI-generated state changes.
- Test denied access as well as allowed access.

No claim of perfect security is permitted. Record threat coverage, evidence, residual risks, and remediation.

## 10. Migration, backup, and recovery provisions

Each migration must have a unique version, purpose, preconditions, postconditions, safe retry behavior, pre-migration restorable backup, production-like test, validation queries, rollback or forward-repair plan, and source commit reference.

A backup is not proven until a restore is completed and integrity checks pass. Define recovery point and recovery time objectives only after owner-approved service expectations and prototype measurements.

## 11. 360-degree verification protocol

For each bounded test region and each required layer:
- Test north, south, east, west, and intervening sectors at a stated spatial resolution.
- Check boundaries, indoor/outdoor transitions, elevation, occlusion, collision coverage, roads, buildings, utilities, habitats, water, and services.
- Check that weather, wind, human activity, animal activity, and infrastructure consequences agree across subsystem records.
- Check cross-region streaming and simulation handoffs.
- Save, reload, and repeat critical queries.
- Record tested scope, test version, evidence, missing items, severity, and disposition.

A completed scan means only that the defined region and layers passed the stated checks. It is not a claim that every location or system in the entire world has been verified.

## 12. Decisions reserved for the project owner

- First region, community, and jurisdiction.
- First playable scenario and learning objectives.
- Initial world population and simulation density.
- Which environment interactions are simulated versus visual in the first slice.
- Database engine, game engine, hosting, networking, and offline synchronization model.
- Target concurrency, latency, availability, storage, device, battery, and operating-cost objectives.
- Privacy, retention, moderation, legal-review, and canon-approval authorities.
- Physical schema, SQL generation, and implementation schedule.
- Release, publication, film production, and broadcast decisions.

## 13. Verification status

**Verified in this work session:** Existing GitHub drafts were read; this document was created as an additive draft on a separate development branch.  
**Not implemented or tested:** No physical database schema, SQL migration, ERD implementation, running service, game integration, performance test, security audit, restore drill, or playable build is claimed.  
**Not recovered:** The historic original V63/R2 source ZIP is not established as recovered by this work.  
**Owner authority:** Final approval remains with the project owner.

## 14. Next engineering sequence

1. Review this conceptual dictionary against Database Analysis 0.2 and the SMP.
2. Resolve terminology and any conflicting or duplicate entities in a new additive revision.
3. Produce a visual conceptual ERD and a requirements-to-test matrix.
4. Choose one bounded prototype only after owner-reserved setting and jurisdiction decisions.
5. Convert only that approved slice into a versioned physical schema and migrations.
6. Run integrity, privacy, security, idempotency, save/restore, and performance tests.
7. Integrate recovered original material only after provenance and digest verification.

**Governing sequence: Preserve first. Verify second. Integrate third. Expand carefully. The project owner retains final authority.**
