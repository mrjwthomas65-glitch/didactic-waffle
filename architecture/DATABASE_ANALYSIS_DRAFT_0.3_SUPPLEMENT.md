# FIVE-MILE GHOST — Database Analysis, Data Dictionary, and Gap-Fill Supplement
**Document status:** Draft 0.3 — additive supplement to Database Analysis Drafts 0.1 and 0.2.  
**Authority:** Project owner retains final authority.  
**Working scope:** ChatGPT and GitHub only.  
**Preservation status:** This file is new work on a separate development branch. It does not replace, overwrite, authenticate, or claim recovery of any historical source, V63/R2, or original project artifact.  
**Implementation status:** Design specification only. No database, executable traffic system, migration, or production service is claimed to be implemented.

## 1. Purpose and relationship to prior drafts
Draft 0.2 establishes the recommended logical domains and preservation/security principles. This supplement fills in the next design layer: common field definitions, core relationship rules, traffic and merging data, world-coverage checks, cross-domain transaction boundaries, and measurable data-quality checks.

This is intentionally vendor-neutral. No database engine, game engine, hosting provider, coordinate system, first jurisdiction, or production scale is selected here.

## 2. Data classification and authority vocabulary
Every persistent record must be classifiable by both its data type and its authority.

### 2.1 Record authority states
- **Observed:** directly recorded from an identified observation or approved input.
- **Simulated:** produced by a named simulation rule/version from recorded inputs.
- **Generated:** produced by an AI or procedural generator; not authoritative merely because it exists.
- **Proposed:** awaiting review or approval.
- **Approved:** accepted by the authorized project role for the stated purpose.
- **Corrected:** superseded by a traceable correction; original evidence remains retained.
- **Retired:** no longer active, retained for history and compatibility.
- **Disputed:** evidence or authority is contested and must not silently drive consequential decisions.

Do not collapse these states into a single boolean such as `is_valid`.

### 2.2 Authority boundaries
1. The project owner controls reserved project decisions, Commander identity, canon approval, and release authorization.
2. Game accounts, player characters, simulation agents, response-team roles, and fictional government offices are distinct identities.
3. AI-generated content may suggest changes but cannot grant permissions, alter protected identity assets, publish law, impose consequential player penalties, or establish canon without the applicable approval.
4. A fictional law is not real-world legal advice. Real-world legal references require a named jurisdiction, dated source, and qualified review before publication.

## 3. Common field dictionary
Use these logical types and map them to the selected database only after the owner approves a bounded prototype.

| Logical field/type | Meaning and rule |
|---|---|
| `id` / immutable identifier | Globally unique, never recycled; opaque to users. |
| `schema_version` / version string | Identifies the record contract used to validate the record. |
| `status` / controlled enum | Must use a documented domain-specific state list. |
| `created_at`, `updated_at` / timestamp | System-recorded UTC timestamps; never substitute for in-world time. |
| `occurred_at` / timestamp | When an event happened in the simulated or story world. |
| `valid_from`, `valid_to` / interval | Period during which a fact, assignment, policy, or law applies. Use an explicit open-ended convention. |
| `source_kind` / controlled enum | Owner input, player input, imported source, sensor/observation, simulation, AI generation, or approved editorial source. |
| `source_ref` / identifier or URI | Stable reference to evidence, source asset, source commit, or originating record. |
| `created_by` / service or actor ID | Identifies the accountable actor or service, not a display name. |
| `approval_state` / controlled enum | Proposed, approved, rejected, suspended, or disputed as appropriate. |
| `approved_by`, `approved_at` | Approval identity and time; required for protected consequential changes. |
| `jurisdiction_id` / nullable foreign key | Required when a legal or jurisdiction-specific rule applies. |
| `world_position` / spatial value | Coordinates plus coordinate-reference identifier, units, altitude/elevation convention, and precision. |
| `privacy_classification` / controlled enum | Public, internal, restricted, or highly restricted; exact labels to be finalized in security policy. |
| `correlation_id` / identifier | Connects related events across services without merging their authority. |
| `idempotency_key` / scoped identifier | Prevents a retry from applying the same consequential operation twice. |
| `change_reason` / text plus code | Explains a correction, transition, or administrative action. |
| `record_digest` / cryptographic digest | Integrity reference for immutable source snapshots or approved artifacts; algorithm and encoding documented by implementation. |

Do not force all fields into every table. Define reusable record envelopes and explicit domain-specific requirements. Never store secrets, private signing keys, or authentication credentials in ordinary world records.

## 4. Core domain dictionary — minimum required entities
This is the minimum conceptual inventory for the first database design pass, not a declaration that every entity must be implemented in the first playable build.

### 4.1 Identity, player, and protected project identity
- **Account:** private platform account reference and account state.
- **PlayerProfile:** player-facing preferences, accessibility settings, and consent references.
- **Character:** in-world identity, status, and world relationships; separate from Account.
- **CharacterVersion:** versioned name, appearance, biography, and approved attributes.
- **ActorPrincipal:** human, service, simulation agent, or editorial identity performing an action.
- **RoleAssignment:** principal-to-role assignment with scope and validity interval.
- **PermissionGrant:** narrowly scoped permission with issuer, reason, expiry, and revocation history.
- **ProtectedIdentityAsset:** protected source image/identity asset with provenance, digest, access policy, and owner approval.
- **ApprovalRecord:** decision, authority, evidence, timestamp, scope, and decision status.

Commander identity rule: the approved Commander photograph and identity remain unchanged until the project owner explicitly authorizes retirement and any subsequent action. No automated process, rewrite, derivative, or generated asset may replace it.

### 4.2 World geography and 360-degree coverage
- **WorldRegion:** named bounded world region.
- **Place:** town, city, district, facility, or named site within a region.
- **SpatialCell:** bounded simulation/streaming unit.
- **GeometryRecord:** validated point, line, polygon, or volume with coordinate-reference metadata.
- **CoverageProbe:** test location, direction, height band, time, expected content, and observed result.
- **CoverageFinding:** missing, duplicated, occluded, stale, or inconsistent world content with severity and evidence.
- **JurisdictionBoundary:** versioned geographic boundary with effective interval.

Coverage must test full surroundings, not just four screenshots. At minimum, tests cover north, south, east, west, intermediate bearings, overhead/vertical layers, underground or indoor transitions where present, region edges, occlusion, and movement between streamed cells. A coverage test records what was checked and what was not checked; it never labels an untested direction as passed.

### 4.3 People, society, education, and careers
- **PersonAgent:** fictional person or population agent, with an explicit fictional identity boundary.
- **Household:** household membership with effective dates.
- **Community:** local community and civic context.
- **Organization:** employer, nonprofit, school, service, agency, or other institution.
- **Occupation:** standardized fictional occupation definition.
- **CareerPath:** sequence of possible roles and prerequisites, not a guaranteed outcome.
- **Skill / Qualification:** skill evidence, qualification issuer, validity, and expiry where applicable.
- **EducationProgram:** learning activity, eligibility, completion, and assessment.
- **LifeEvent:** significant personal or community event with privacy and narrative rules.
- **ServiceAccessRecord:** access to public or community services, with minimal necessary data.

Do not encode stereotypes as behavioral rules. Outcomes should reflect individual choices, skills, opportunity, local conditions, institutions, and circumstances. Generated agents must not be treated as real persons.

### 4.4 Environment, buildings, and infrastructure
- **WeatherState:** time-bounded weather conditions and source/simulation version.
- **WindField:** direction, speed, height band, spatial extent, and time.
- **Tree / Plant / Species / Habitat:** species and ecological relationships, condition, season, and habitat.
- **AnimalAgent:** species, habitat, needs, movement bounds, and welfare state.
- **WaterSystem:** water body, flow, level, quality, and connected infrastructure.
- **Building / BuildingComponent:** structure, function, condition, accessibility, occupancy class, and lifecycle.
- **UtilityNetwork / UtilityNode / UtilityLink:** service dependencies and operating state.
- **RoadSegment / Lane / Intersection:** road geometry, direction, lane connectivity, controls, and applicable traffic rules.
- **PublicFacility:** hospital, shelter, school, government facility, or other public service location.
- **MaintenanceWorkOrder:** reported defect, priority, assignment, status, and verified completion.
- **DamageAssessment / RepairEvent:** damage evidence, safety status, repair activity, and restoration confirmation.

Environment and infrastructure are connected by explicit relationships and bounded simulation rules. Visual wind, rain, smoke, or damage effects are not proof that physical interactions have been simulated.

### 4.5 Government, law, justice, custody, and reentry
- **GovernmentBody:** fictional or researched real-world institution, with jurisdiction and authority source.
- **LawInstrument:** law, regulation, policy, or procedure, each with issuer, jurisdiction, source, version, effective period, and status.
- **LegalRule:** structured rule or reference to authoritative text; never infer legal meaning from a title alone.
- **Court / Case / Filing / Hearing / Decision / Appeal:** separate dated records and procedural relationships.
- **CustodyEvent:** lawful custody status transition with jurisdiction, authority reference, date, and review route.
- **OversightReview:** investigation, finding, remedy, and accountability status.
- **RehabilitationProgram / ReentryPlan:** voluntary or legally applicable program, education, employment support, and follow-up.

For stories set in a real jurisdiction, identify the jurisdiction and date and verify current primary sources before writing legal procedure. For fictional jurisdictions, label law and procedure as fictional. Show due process, counsel/access routes, hearings, appeals, oversight, rehabilitation, and reentry. Do not create instructional prison-escape or violence procedures.

### 4.6 Incidents, response, and humanitarian recovery
- **Incident:** event requiring assessment or response.
- **Hazard:** hazard type, affected area, uncertainty, and time window.
- **Alert:** message, audience, authority, issue time, expiry, and correction history.
- **SituationAssessment:** observed facts, confidence, gaps, and assessor.
- **Dispatch:** assigned organization, task, location, status, and coordination reference.
- **Responder / Qualification:** responder identity and validated capability.
- **Resource:** inventory, capacity, location, ownership, and availability.
- **Shelter / HumanitarianNeed / AidDelivery:** civilian needs, eligibility, delivery, and confirmation.
- **EssentialServiceStatus:** water, power, health, transport, communications, food access, and other essential service state.
- **RecoveryAction:** restoration, rebuilding, reunification, community support, and long-term follow-up.
- **AfterActionReview:** lessons, evidence, responsible parties, and tracked corrective actions.

The data model prioritizes civilian protection, coordination, lawful accountability, medical and humanitarian assistance, family reunification, essential services, and recovery. It does not store operational attack instructions.

### 4.7 Traffic and mobility — merging is a coded behavior requirement
The existing Traffic and Mobility Rules draft is a written design provision. It is not executable traffic code and does not prove that merging behavior has been implemented. The following records define the data contracts needed before engine-specific code is written.

- **RoadSegment:** stable road identity, geometry, road class, speed context, and jurisdiction.
- **Lane:** parent road, geometry, direction, lane type, status, and effective period.
- **LaneConnection:** directed connection between an incoming and outgoing lane, with merge/diverge/continue relation.
- **MergeZone:** bounded merge area, priority rule reference, lane-ending context, and geometry.
- **TrafficControl:** sign, signal, marking, temporary control, and effective period.
- **VehicleAgent:** simulated vehicle class, dimensions, mass class, dynamics profile, and current state.
- **VehicleStateSample:** timestamped position, speed, acceleration, heading, lane, and simulation version.
- **DriverBehaviorProfile:** bounded behavior parameters; never an unreviewed stereotype or real-person profile.
- **RightOfWayRule:** jurisdiction-specific rule reference and validity interval.
- **TrafficEvent:** yield, merge, lane change, stop, collision, obstruction, or emergency passage event.
- **RoadCondition:** weather-related surface/visibility state and evidence.
- **TrafficIncident:** closure, roadwork, obstruction, collision, or congestion record.

Required merge behavior contract:
1. Validate that the source lane and target lane connect to the same approved merge zone.
2. Resolve the applicable jurisdiction and effective right-of-way rule.
3. Check vehicle state, available gap, speed difference, visibility, road condition, and surrounding agents.
4. Select a bounded action: maintain lane, adjust speed, yield, merge, or stop safely.
5. Reserve or re-check the intended space so two agents do not claim the same gap.
6. Apply the state transition once using an idempotent event key.
7. Record the inputs, rule version, decision, and outcome for replay and review.
8. Detect unsafe gaps, abrupt braking, collisions, deadlocks, and impossible lane transitions.
9. On missing data or rule conflict, use a conservative safe behavior and record the degraded state.
10. Replay controlled scenarios to compare deterministic results and human-reviewed realism.

Required merge test cases include light/medium/heavy traffic, short and long acceleration lanes, stop-and-go flow, lane closure, rain, wind, low visibility, emergency vehicles, pedestrians near junctions, delayed updates, paused simulation, and duplicate event retries. The engine-specific implementation and numerical thresholds remain open until an engine and test environment are selected.

### 4.8 Film and story continuity
- **FranchiseEra:** chronology period, world conditions, and transition rules.
- **Film / Episode / Scene:** production-independent story identity and chronology.
- **StoryArc:** theme, conflict, purpose, and resolution state.
- **CanonFact:** approved fact with source, owner approval, and change history.
- **CharacterArc:** character state and development over time.
- **WorldEventReference:** link between fictional world event and story depiction.
- **ContinuityIssue:** conflict, severity, evidence, and resolution.
- **SimilarityReview:** comparison against prior works, with human reviewer and result.
- **ReleaseWindow:** proposed schedule only until a distributor confirms actual dates.
- **ContentSuitabilityReview:** rating rationale, accessibility, and prohibited-content checks.

A weekly premiere plus one repeat on a different night is a distribution ambition, not a confirmed broadcast commitment. Similarity checks can reduce repetition but cannot guarantee that no future story will ever repeat an element.

## 5. Required relationship rules and constraints
1. Every child record references a stable parent ID; display names are never foreign keys.
2. Every many-to-many relationship uses a join record with its own ID and, when applicable, a validity interval.
3. A person may change household, community, employer, qualification, or career status over time; retain history.
4. A place may have multiple overlapping environmental conditions, but each condition must define its spatial and temporal extent.
5. A jurisdiction boundary and a law version must be effective-dated; overlapping active versions must be resolved by explicit rule, not last-write-wins.
6. Every legal proceeding is scoped to the jurisdiction and law version applicable at the relevant time.
7. A response dispatch references an incident, assigned organization, qualified responders, and resources; resource allocation must not exceed recorded availability.
8. Every aid delivery has a unique operation key to prevent duplicate delivery on retries.
9. Every traffic event references the road/lane geometry and simulation/rule versions used to evaluate it.
10. Every canon fact references its approval evidence and source; generated text alone is insufficient.
11. Every derivative asset references one exact source version and has its own digest and approval state.
12. Retired, corrected, or superseded records remain traceable; deletion is restricted to approved privacy/legal workflows.

## 6. Cross-system transaction and event boundaries
Use a single atomic transaction where a state change and its authoritative event must be accepted together. For asynchronous work, use a durable outbox/inbox pattern or equivalent so retries cannot duplicate consequential effects.

Examples:
- **Traffic merge:** validate gap and right-of-way, update vehicle/lane state, and append one traffic event as one controlled operation.
- **Humanitarian aid:** reserve available stock, assign delivery, confirm receipt, and append an auditable delivery event; a retry must not deliver twice.
- **Law publication:** validate issuer authority, jurisdiction, source, version, and effective dates before changing the active rule projection.
- **Canon approval:** store the decision and approval evidence before a fact enters the approved canon view.
- **Asset recovery:** preserve the recovered bytes, calculate digest, record provenance, and compare against candidates before any integration.
- **Catastrophe recovery:** track incident, service outage, shelter needs, aid, repair, and community recovery as linked records without collapsing distinct agencies or responsibilities.

## 7. Data-quality and integrity scorecard
Every check produces a timestamped result, scope, rule version, evidence reference, and status: PASS, FAIL, BLOCKED, or NOT RUN.

| Check | Failure example |
|---|---|
| Stable identity | Duplicate or recycled ID |
| Referential integrity | Orphaned character, building, law, or event |
| Temporal integrity | End date before start date; impossible chronology |
| Jurisdiction integrity | Law applied outside its scope or effective period |
| Provenance completeness | Consequential fact has no source or approval evidence |
| Canon integrity | Generated fact appears as approved canon without approval |
| Spatial integrity | Invalid geometry, missing coordinate reference, or unexplained coverage gap |
| Traffic integrity | Lane connection impossible; duplicate merge; unsafe or deadlocked state |
| Resource integrity | Aid or responder allocation exceeds available capacity |
| Privacy boundary | Private account data exposed to public world query |
| Asset integrity | Derivative lacks exact source version or digest |
| Recovery integrity | Backup exists but restore has not been tested |
| Migration integrity | Schema migration loses records or cannot be safely retried |
| Continuity integrity | Story conflicts with approved chronology or protected identity |

Do not report a percentage score unless the denominator, test scope, and unrun checks are visible. A clean document review is not a database test.

## 8. First implementation slice — recommended, not owner-selected
After the project owner selects a region and jurisdiction, implement a small end-to-end slice containing:
- one bounded community and jurisdiction;
- a few roads, lanes, intersections, and one merge zone;
- a small set of fictional people, households, buildings, and public facilities;
- local weather and wind with a limited tree/habitat interaction;
- one response organization and a non-operational humanitarian recovery scenario;
- a small set of versioned laws/policies and one fictional or carefully sourced civic procedure;
- one story reference that reads approved world facts without changing them.

Acceptance requires save/load, valid relationships, jurisdiction lookup, one traffic merge replay, duplicate-retry protection, privacy negative tests, backup restoration, and a traceable change history. Numerical performance targets must be set from a measured prototype and approved by the owner.

## 9. Explicit open decisions — not silently assumed
- First playable location, jurisdiction, and legal source policy.
- Game engine, database engine, hosting, and network architecture.
- Coordinate reference, world units, spatial cell size, and simulation time model.
- Initial population scale and simulation fidelity.
- Which natural systems are simulated versus visual in the first slice.
- Traffic model fidelity and owner-approved safety/realism thresholds.
- Data retention, privacy classification details, and moderation appeal policy.
- Backup/recovery objectives and acceptable operating costs.
- Canon approval workflow and protected asset access list.
- Distribution partner, weekly release day/time, and repeat night.

## 10. Preservation, rewrite, and integration procedure
1. Keep all existing drafts and source artifacts unchanged.
2. Label every new document and reconstruction as a draft or recovery candidate.
3. Capture repository commit, file path, blob digest, and source provenance for every reviewed artifact.
4. Compare new work against prior drafts and identify additions, conflicts, and unresolved questions.
5. When an authenticated historical original becomes available, preserve it byte-for-byte first and verify its digest and provenance.
6. Compare the original with the current draft; do not assume either is correct merely because it is older or newer.
7. Integrate supported material through a new, traceable revision or change record.
8. Never silently overwrite the original. Any future replacement of a working document must retain the exact prior version and a reviewable diff.

## 11. Verification statement
This supplement is a written design addition only. It does not prove that a database schema, SQL, executable traffic code, AI system, simulation, APK, movie, broadcast schedule, or recovery process has been implemented or tested. The repository contains design drafts. Implementation status must be established from source commits, executable artifacts, test evidence, and verified restoration results.

**Governing sequence:** Preserve originals → analyze evidence → specify contracts → owner approves bounded scope → implement on an isolated branch → test → review → integrate with traceability.  
**Final authority:** The project owner retains final authority over all project decisions.
