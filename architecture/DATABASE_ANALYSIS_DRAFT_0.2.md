# FIVE-MILE GHOST — Database Analysis and Data Architecture
**Status:** Draft 0.2 — additive refinement of Draft 0.1; proposed architecture, not implemented or tested.  
**Authority:** Project owner retains final authority.  
**Working scope:** ChatGPT and GitHub.  
**Preservation rule:** Draft 0.1 remains unchanged. This document is a rewrite/refinement, not an authenticated historical original and not V63/R2.

## 1. Executive recommendation

Use a **relational system of record with explicit spatial, temporal, and event-history capabilities** for authoritative world state. Keep large media in controlled object storage, derived search/analytics outside the transaction core, and caches disposable. Do not select a database vendor or promise global scale until a bounded prototype has measured the workload.

The database must explain not only *what is true now*, but also:
- what happened, where, and when;
- which jurisdiction and rules applied;
- who or what produced the record;
- whether the record is observed, simulated, generated, proposed, or owner-approved;
- what changed, why it changed, and how to reconstruct or correct it.

The database is not the whole living world. It is the authoritative record and coordination foundation for bounded simulation services.

## 2. Non-negotiable data principles

1. **Stable identity:** use immutable, non-recycled IDs. Never use display names as primary keys.
2. **Authority separation:** distinguish account identity, in-world character identity, simulation identity, and story/canon identity.
3. **Provenance on consequential data:** record source, creator/service, model/rule version, approval state, and evidence references.
4. **Temporal clarity:** distinguish world/event time from database-recorded time. Support effective-dated laws and policies.
5. **Canon protection:** generated dialogue or AI output cannot silently become authoritative history or canon.
6. **Jurisdiction specificity:** laws and public procedures are scoped by jurisdiction and effective period; no universal legal assumptions.
7. **Privacy minimization:** keep real-account personal data isolated from public game-world data; collect only what is necessary.
8. **Recoverability:** version schemas, make migrations repeatable, preserve source snapshots, and test restoration.
9. **Auditable correction:** correct errors with traceable amendments; do not silently rewrite consequential history.
10. **Bounded simulation:** every automated process has limits, timeouts, idempotency, and safe failure behavior.

## 3. Recommended logical data layers

| Layer | Owns | Must not own |
|---|---|---|
| Identity and access | Accounts, authentication references, roles, consent, permissions | Public character biography or story canon |
| Authoritative world state | Current approved state of characters, places, infrastructure, ecology, institutions | Disposable caches or unreviewed AI output |
| Event history | Immutable event records and correction links | Presentation-only animation |
| Spatial and temporal index | Location, geometry, time windows, jurisdiction lookup | Legal interpretation or narrative approval |
| Content and canon registry | Approved story facts, rights, assets, continuity | Live player credentials |
| Media/object registry | Asset metadata, digests, rights, storage references | Uncontrolled copies of private keys |
| Analytics and telemetry | Aggregated metrics and operational evidence | Authoritative player/world state |
| Cache and read models | Rebuildable projections for performance | Unique facts that cannot be reconstructed |

## 4. Core domain model

### A. Accounts, characters, and authority
- Account
- AuthenticationReference
- PlayerProfile
- Character
- CharacterIdentityVersion
- Role
- Permission
- ConsentRecord
- Session
- SecurityAuditEvent

Keep account identifiers and private contact data in a restricted boundary. Other players and narrative generation should receive only approved in-world data. Character identity changes must be versioned and governed. The Commander's approved photograph is a protected source asset with provenance and owner approval; no replacement before retirement.

### B. Geography, space, and jurisdictions
- World
- Region
- Jurisdiction
- Place
- SpatialCell
- Geometry
- CoordinateSystem
- TerrainFeature
- ClimateZone
- DirectionalCoverageCheck

Use a documented coordinate reference, units, coordinate precision, and geometry validity rules. Support indoor/outdoor, elevation, underground spaces, boundaries, and transitions. A north/south/east/west check is a coverage and consistency test, not four decorative camera views.

### C. People, households, organizations, and opportunity
- Person
- Household
- Community
- Organization
- Relationship
- Occupation
- CareerPath
- Skill
- Qualification
- EducationProgram
- LifeEvent
- ServiceAccess

Represent fictional people respectfully and avoid stereotypes. Do not infer sensitive real-world traits from appearance or generated dialogue. Career pathways should depend on relevant experience, qualifications, decisions, opportunity, and local conditions.

### D. Natural systems
- Species
- Animal
- Plant
- Tree
- Habitat
- Ecosystem
- Season
- WeatherState
- WindField
- WaterSystem
- EnvironmentalObservation
- EcologicalEvent

Separate visual effects from simulated facts. Environmental records need a time, spatial extent, source or simulation version, and confidence/quality where estimates are used. Define bounded interactions among wind, weather, trees, water, wildlife, habitat, and human activity.

### E. Buildings and infrastructure
- Building
- BuildingComponent
- Road
- Lane
- Intersection
- UtilityNetwork
- TransportRoute
- CommunicationsNode
- PublicFacility
- AssetCondition
- MaintenanceWorkOrder
- Outage
- RepairEvent

Track lifecycle, occupancy, accessibility, dependency, condition, maintenance, damage, outage, and repair. Buildings and infrastructure depend on people, utilities, roads, services, weather, and maintenance.

### F. Government, laws, courts, and custody
- GovernmentBody
- Jurisdiction
- Law
- Regulation
- Policy
- LegalAuthority
- EffectivePeriod
- Court
- Case
- Charge
- Hearing
- Decision
- Appeal
- CustodyEvent
- OversightReview
- RehabilitationProgram
- ReentryPlan

A law record must identify jurisdiction, issuing authority, citation/source, version, effective dates, and supersession status. A fictional rule must be labeled fictional. If a story uses real law, it requires researched, dated review. The system must support due process, appeals, corrections, oversight, rehabilitation, and reentry. Do not model or teach real-world evasion or prison-escape procedures.

### G. Incidents, response, and humanitarian recovery
- Incident
- Hazard
- Alert
- SituationAssessment
- Dispatch
- ResponseOrganization
- Responder
- Qualification
- Resource
- Shelter
- MedicalAidEvent
- HumanitarianNeed
- AidDelivery
- RecoveryAction
- AfterActionReview
- RebuildPlan

Model the full lifecycle: context, detection, public information, assessment, coordination, aid, essential-service restoration, recovery, accountability, and long-term effects. For fictional national emergencies, keep the database focused on civilian protection, continuity of essential services, humanitarian logistics, reunification, recovery, and the social consequences—not operational attack instructions.

### H. Narrative and franchise continuity
- StoryArc
- Film
- Episode
- Scene
- CharacterArc
- CanonFact
- WorldEvent
- PlayerChoice
- Consequence
- ContinuityLink
- ContentRating
- SimilarityReview
- RightsRecord

A story may reference simulated events, but it cannot silently change authoritative world state. Record chronology, character status, losses, unresolved consequences, and references to earlier works. Similarity review reduces accidental repetition; it cannot mathematically guarantee none.

### I. Source assets and recovery
- SourceAsset
- AssetDerivative
- Creator
- PermissionRecord
- ApprovalRecord
- VersionRecord
- CryptographicDigest
- ChangeRecord
- RecoveryCandidate
- EvidenceReference

Preserve originals byte-for-byte. Store hashes and provenance separately from derived assets. A rewrite must never be labeled an original. When an authenticated historic item is recovered, preserve and verify it first, compare it with the rewrite, then integrate supported material through a traceable change record.

## 5. Relationship and cardinality rules

- A World contains Regions; Regions contain Places and SpatialCells.
- A Place may contain many Buildings, RoadSegments, Facilities, Habitats, and time-bounded EnvironmentalConditions.
- A Person may participate in multiple Households, Communities, Organizations, EducationPrograms, and CareerPaths over time.
- A Jurisdiction governs defined Places for a defined period and publishes versioned Laws and Policies.
- An Incident affects one or more Places and entities; it may produce Alerts, Assessments, Dispatches, AidDeliveries, and RecoveryActions.
- A ResponseOrganization assigns qualified Responders and Resources to a Dispatch or Incident.
- A WorldEvent may be referenced by multiple StoryArcs, Films, Episodes, and Scenes.
- A CanonFact must link to approval evidence and a change record.
- A SourceAsset may have many Derivatives; each derivative points to exactly one source version and records its own digest and approval.
- A legal Case may have multiple Hearings, Decisions, Appeals, and CustodyEvents; each event has its own date and jurisdiction context.

Use explicit join entities for many-to-many relationships. Give every relationship a validity period when membership or authority can change over time.

## 6. Required record envelope

Every persistent authoritative record should include, as applicable:

| Field | Purpose |
|---|---|
| id | Immutable unique identifier |
| schema_version | Version of the record contract |
| record_status | Proposed, active, suspended, retired, corrected, or tombstoned |
| created_at / updated_at | System-recorded timestamps |
| valid_from / valid_to | World or legal validity interval |
| occurred_at | Time the represented event occurred |
| jurisdiction_id | Applicable legal/policy scope |
| source_type / source_id | Origin of the information |
| created_by | Player, approved editor, or service identity |
| approval_state / approved_by | Governance for consequential facts |
| provenance_ref | Evidence or source reference |
| correlation_id | Connect related cross-system operations |
| idempotency_key | Prevent duplicate effects from retries |
| privacy_classification | Access and retention handling |
| change_reason | Why a correction or transition occurred |

Do not force irrelevant fields into every table. Use a shared envelope or common conventions while keeping domain-specific schemas clear.

## 7. State transitions and event history

Use transactions for changes that must succeed together. For consequential changes, append an event record and update the current-state projection in one controlled transaction or through a reliable outbox pattern.

Examples of event types:
- CharacterCreated / CharacterStatusChanged
- BuildingConditionChanged / UtilityOutageStarted / UtilityRestored
- WeatherConditionUpdated
- LawPublished / LawSuperseded
- IncidentReported / AlertIssued / AidDelivered / RecoveryCompleted
- CanonFactProposed / CanonFactApproved / CanonFactCorrected
- AssetRegistered / DerivativeApproved / SourceRecovered

Events should be immutable after acceptance. If an event is wrong, append a correction or superseding event with reason and authority; do not silently edit the historical event. Avoid full event sourcing for every table unless the prototype proves it is justified. Use event history where auditability and replay have clear value.

## 8. Integrity, constraints, and indexes

Required controls:
- Primary keys and foreign keys for all authoritative relationships.
- Unique constraints for stable external identifiers within their issuer scope.
- Check constraints for valid ranges, enumerations, and date ordering.
- Exclusion/overlap rules where only one active assignment or legal version may apply in a defined scope.
- Spatial indexes for proximity, containment, and region queries.
- Time indexes for event chronology and effective-date lookups.
- Composite indexes based on measured query patterns, not guesses.
- Referential deletion policies: restrict, cascade only when safe, or tombstone.
- Explicit units and coordinate reference metadata.
- Data-quality checks for orphan records, duplicate canonical IDs, invalid geometries, missing provenance, and impossible chronology.

Do not add indexes to every field. Measure write overhead and query plans.

## 9. Migrations, backups, and recovery

Every migration must:
1. Have a unique version and written purpose.
2. Declare preconditions and postconditions.
3. Be repeatable or safely detect prior completion.
4. Preserve a restorable pre-migration backup.
5. Run against a production-like copy before release.
6. Validate row counts, constraints, critical queries, and referential integrity.
7. Define rollback or forward-repair behavior.
8. Record the exact source commit and schema version.

Set recovery point and recovery time objectives only after the owner approves service expectations and prototype costs. Test actual restoration, not merely backup creation. Keep backup encryption keys and signing secrets outside the repository.

## 10. Privacy, security, and governance

- Separate private account data from public in-world records.
- Apply least privilege by service, role, environment, and data classification.
- Encrypt data in transit and at rest where appropriate.
- Redact secrets and personal information from logs and diagnostics.
- Set retention periods and deletion/anonymization rules before production.
- Require approval for legal, safety, identity, canon, and other consequential changes.
- Log access to protected assets and high-impact records.
- Treat player-generated text, uploaded content, and AI output as untrusted input.
- Prevent prompt injection or content from granting tools/database permissions.
- Require human review for consequential AI-generated world changes.

No system can honestly promise perfect security. Record threat coverage, test evidence, unresolved risks, and remediation status.

## 11. Scale and performance strategy

Do not begin with a promise of unlimited players or a single worldwide simulation tick. Prototype:
- regional simulation boundaries and cross-region event propagation;
- interest management and level-of-detail updates;
- asynchronous processing for noncritical world events;
- read replicas or projections for read-heavy views;
- partitioning only when measured volume justifies it;
- offline/mobile synchronization and conflict resolution;
- queue back-pressure, retries, deduplication, and poison-message handling.

Measure target concurrency, active entities, event rate, p95/p99 latency, write throughput, storage growth, bandwidth, battery use, and operating cost. The first prototype must establish realistic limits.

## 12. First database proof — proposed, not owner-selected

Recommendation for a small vertical slice: one bounded community with a small road network, a public facility, a few households, local weather/wind, wildlife/habitat, one jurisdiction, one response organization, and one non-operational emergency/recovery scenario.

Demonstrate:
1. Create and persist a place, household, character, building, road, and habitat.
2. Advance a bounded environmental condition.
3. Record an incident and its affected entities.
4. Coordinate response resources and humanitarian needs.
5. Restore an essential service and record recovery.
6. Show the same event in the world history and an approved narrative reference without duplicating or contradicting facts.
7. Save, close, reload, and verify the same authoritative state.
8. Run a schema migration on a copy and restore from backup.

This is a recommendation only. The project owner has not yet selected the first region, jurisdiction, engine, database technology, or playable scenario.

## 13. Database acceptance criteria

A prototype is not accepted until evidence demonstrates:
- all required entities have stable IDs and valid relationships;
- jurisdiction and effective-date queries return the correct applicable rule;
- event and record times are distinguishable and ordered correctly;
- no generated output becomes canon without approval;
- duplicate retries do not duplicate aid, costs, custody, or other consequential effects;
- invalid foreign keys, dates, geometry, and state transitions are rejected;
- migrations are repeatable and data remains readable;
- backup restoration succeeds and matches integrity checks;
- privacy boundaries and permissions pass negative tests;
- measured performance meets owner-approved prototype targets;
- save/load and offline conflict behavior are documented and tested.

## 14. Open decisions reserved for the project owner

- First playable region and jurisdiction.
- Initial character, community, and simulation scope.
- Which environmental interactions are simulated versus visual in the first build.
- First response-team education and humanitarian scenario.
- Database engine, game engine, hosting, and offline requirements.
- Target concurrency, latency, availability, cost, and recovery objectives.
- Privacy, retention, moderation, and canon-approval authorities.
- Whether and when a formal ER diagram or SQL schema is authorized.

## 15. Verification status and next work

**Verified in this GitHub review:** Draft 0.1 exists in the accessible repository and was read.  
**Created by this revision:** a more detailed additive database architecture draft.  
**Not verified or claimed:** a running database, SQL migrations, ERD implementation, application integration, performance test, security audit, backup restore, recovered V63/R2, or playable build.

Next sequence:
1. Compare Draft 0.2 against the SMP and auxiliary-systems register.
2. Produce a data dictionary and conceptual ERD from this model.
3. Select a bounded first scenario and jurisdiction only with owner authority.
4. Convert only that approved slice into versioned schema and migration tests.
5. Preserve every historical source and integrate authenticated originals when recovered.

**Governing rule:** Preserve first. Verify second. Integrate third. Expand carefully. The project owner's authority remains final.
