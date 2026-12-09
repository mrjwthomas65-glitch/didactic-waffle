# FIVE-MILE GHOST — Database Analysis and Data Architecture
**Status:** Draft 0.1 — proposed architecture, not implemented or tested.  
**Authority:** Project owner retains final authority.  
**Rule:** Additive work only. Preserve originals and record every later integration.

## 1. Purpose
Define a durable data foundation for a realistic, persistent, globally adaptable 360-degree living world. The database must represent people, communities, buildings, animals, trees, wind, weather, catastrophes, response teams, education, government, jurisdiction-specific laws, justice processes, recovery, and long-term story continuity without turning generated fiction into unreviewed canonical truth.

## 2. Design principles
- Stable IDs: every persistent entity receives a non-recycled identifier.
- Explicit ownership and provenance: identify who or what created a record, its source, approval state, and version.
- Separate facts from generated narrative, player claims, simulation estimates, and authoritative canon.
- Jurisdiction-aware law: every law, policy, case, and enforcement action belongs to a defined jurisdiction and effective period.
- Temporal history: preserve when something happened in the world and when the system recorded it.
- Versioned schemas and reversible migrations; test restoration before trusting a backup.
- Privacy by design: collect the minimum player data required, restrict access, define retention, and support appropriate deletion or anonymization.
- Deterministic replay where practical: retain the inputs and version identifiers needed to explain important simulated outcomes.
- No silent retcon: changes to established canon or consequential world state require provenance and review.

## 3. Core data domains and proposed entities

### A. Identity, access, and consent
- PlayerAccount
- PlayerProfile
- CharacterIdentity
- Role
- Permission
- ConsentRecord
- AccessSession
- SecurityAuditEvent

Separate real-world account identifiers from in-world character identities. Do not expose private account data to other players or narrative-generation systems.

### B. Geography and spatial world
- World
- Region
- Jurisdiction
- Location
- SpatialCell
- CoordinateReference
- TerrainFeature
- ClimateZone
- DirectionalCoverageCheck

Use a documented coordinate reference and units. Represent north, south, east, west, altitude, underground/indoor spaces, and time. A 360-degree review must check spatial coverage, occlusion, transitions, and simulation consistency—not merely render four compass directions.

### C. People and society
- Person
- Household
- Community
- Organization
- Relationship
- Occupation
- CareerPath
- EducationProgram
- Skill
- ServiceAccess
- LifeEvent

Represent human diversity respectfully. Do not infer real-world sensitive attributes from appearance or generated dialogue. Careers and future opportunities should emerge from choices, qualifications, relationships, and world conditions—not arbitrary labels.

### D. Natural environment
- Species
- AnimalEntity
- PlantEntity
- TreeEntity
- Habitat
- Ecosystem
- WeatherState
- WindField
- WaterSystem
- Season
- EnvironmentalCondition
- EcologicalEvent

Animals, trees, plants, wind, water, and weather should affect one another through bounded, testable simulation rules. Distinguish visual ambience from simulated state. Record model version and confidence for approximate environmental behavior.

### E. Built environment and infrastructure
- Building
- BuildingComponent
- Road
- Bridge
- UtilityNetwork
- TransportRoute
- CommunicationsNode
- PublicFacility
- MaintenanceWorkOrder
- InfrastructureCondition

Track construction, occupancy, use, deterioration, maintenance, outage, damage, accessibility, and repair. A building is not merely a static asset: it has purpose, people, dependencies, safety conditions, and a lifecycle.

### F. Government, laws, and justice
- GovernmentBody
- Jurisdiction
- Law
- Regulation
- Policy
- EffectiveDateRange
- Court
- LegalCase
- Charge
- Hearing
- Decision
- Appeal
- CustodyEvent
- RehabilitationProgram
- ReentryPlan
- CivilRight
- OversightReview

Law must be modeled as authored, versioned content tied to a jurisdiction and effective date. Do not treat one country's or state's rules as universal. Legal outcomes should be explainable, reviewable, and capable of reflecting due process, appeal, error correction, rehabilitation, and reintegration. Do not provide players with real-world evasion instructions.

### G. Response, education, and recovery
- Incident
- Hazard
- Alert
- Dispatch
- ResponseOrganization
- ResponderRole
- TrainingModule
- Qualification
- Resource
- Shelter
- MedicalAidEvent
- HumanitarianNeed
- AidDelivery
- RecoveryAction
- AfterActionReview
- CommunityRebuildPlan

Response-team education should be experiential and appropriate to the scenario: communication, coordination, safety, first aid concepts, resource allocation, public information, humanitarian care, and recovery. The game is entertainment and self-education, not a substitute for accredited training or professional instruction.

### H. Narrative and continuity
- StoryArc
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

A narrative event can refer to simulation records but cannot overwrite them automatically. Store episode chronology, character state, unresolved consequences, and source references to reduce contradictions and repetition.

### I. Assets, rights, and provenance
- SourceAsset
- AssetDerivative
- Creator
- PermissionRecord
- ApprovalRecord
- VersionRecord
- CryptographicDigest
- ChangeRecord
- RecoveryCandidate

Preserve the approved Commander photograph as a separately controlled source asset when it is available. Derivatives must point to the exact source and approval. No replacement before retirement as directed by the project owner.

## 4. Relationship model (conceptual)
- World contains Regions; Regions contain Locations and SpatialCells.
- Locations contain or reference People, Buildings, Infrastructure, Habitats, and EnvironmentalConditions.
- People belong to or interact with Households, Communities, Organizations, EducationPrograms, and CareerPaths.
- Jurisdictions govern Locations and publish versioned Laws and Policies.
- Incidents affect Locations and Entities; Alerts lead to Dispatches, ResponseActions, AidDelivery, and RecoveryActions.
- ResponseOrganizations assign qualified Responders and Resources to incidents.
- WorldEvents can affect multiple domains and may be referenced by StoryArcs and Episodes.
- CanonFacts cite approved sources and change records.
- SourceAssets connect to Derivatives, Permissions, Approvals, and Digests.

## 5. Data integrity and lifecycle
Every persistent record should define:
- Primary key and required fields.
- Foreign-key relationships and deletion behavior.
- Created, updated, effective, and retired timestamps as applicable.
- Schema version and provenance.
- Validation rules and permitted state transitions.
- Privacy classification and retention policy.
- Audit requirements and recovery procedure.

Use transactions for related state changes. Use idempotency keys for retried operations. Avoid hard deletion of canonical history where retention obligations require an audit trail; use carefully governed tombstones or anonymization when appropriate.

## 6. Event and catastrophe lifecycle
Represent a major event as a linked lifecycle:
1. Conditions and context.
2. Detection or discovery.
3. Alert and public information.
4. Impact assessment.
5. Coordinated response.
6. Humanitarian assistance and essential services.
7. Recovery and rebuilding.
8. Accountability and lessons learned.
9. Long-term community and environmental change.

A single event may affect families, hospitals, schools, roads, utilities, animals, habitats, public agencies, and the economy. Cross-domain references are essential so the world does not behave as disconnected scenes.

## 7. Database quality checks
- Referential integrity: no unexplained orphan records.
- Uniqueness: no accidental duplicate identities or canonical event IDs.
- Temporal validity: effective dates and event chronology are coherent.
- Jurisdiction validity: law and policy apply only where and when appropriate.
- Provenance completeness: canonical records trace to an approved source.
- Migration safety: old data remains recoverable and migration is repeatable.
- Backup integrity: scheduled restore drills succeed against defined recovery objectives.
- Privacy: access and retention rules are tested.
- Performance: indexed queries meet measured targets at expected scale.
- Simulation consistency: spatial, environmental, social, and institutional state transitions agree.

## 8. Scale and performance strategy
Do not assume a single database can efficiently serve every workload. Evaluate relational storage for authoritative transactions, spatial indexing for geography, object storage for large media, cache layers for read-heavy state, and analytics stores for aggregated telemetry. Select technologies only after measured prototypes and device/network constraints are known.

Partitioning, regional simulation, event queues, and interest management may be necessary at large scale. Avoid promising unlimited concurrent players. Define target concurrency, latency, availability, cost, and data-loss objectives before selecting infrastructure.

## 9. Open decisions requiring owner review
- First playable region and its jurisdiction.
- Initial character and community scope.
- Which environmental systems must be simulated in the first build versus represented visually.
- Initial response-team education scenarios.
- Target concurrency and online/offline behavior.
- Database engine and hosting constraints.
- Retention, moderation, and privacy policy details.
- Canon approval workflow and who may approve which classes of content.

## 10. Verification status
This document is a proposed data architecture only. No database implementation, migration, performance result, recovery drill, or schema validation is claimed. Each future implementation must link to a source commit, migration, test evidence, and owner-approved scope.

**Next step:** Convert this domain model into a versioned entity-relationship diagram, data dictionary, and first-scenario schema only after the first playable scenario and jurisdiction are selected.
