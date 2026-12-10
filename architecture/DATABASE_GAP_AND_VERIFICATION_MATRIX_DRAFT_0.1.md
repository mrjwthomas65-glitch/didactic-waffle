# FIVE-MILE GHOST — Database Gap Analysis and Verification Matrix
**Status:** Draft 0.1 — additive analysis of the existing database and master-plan drafts; not an implemented schema or tested database.  
**Authority:** The project owner retains final authority over all decisions.  
**Source basis:** DATABASE_ANALYSIS_DRAFT_0.2.md, AUXILIARY_SYSTEMS_REGISTER_DRAFT_0.1.md, SOURCE_AND_BINARY_ARCHITECTURE_DRAFT_0.1.md, SUPREME_MASTER_PLAN_DRAFT_0.1.md, CORE_PLAYABLE_LOOP_DRAFT.md, FILM_UNIVERSE_CONTINUITY_DRAFT_0.1.md, and TRAFFIC_AND_MOBILITY_RULES_DRAFT_0.1.md as read from the accessible GitHub main branch.  
**Preservation:** This is a new additive analysis. It does not replace, authenticate, or claim to recover V55, V62, V63/R2, or any historic source.

## 1. Executive finding

The current drafts establish a sound conceptual direction: a relational authoritative record, stable identities, temporal and jurisdictional context, provenance, event history, explicit approval boundaries, and recoverable migrations. They do not yet constitute a buildable database specification.

The next database milestone should be a **reviewable conceptual model and data dictionary**, followed by an owner-approved bounded prototype. Do not choose a database vendor, engine, global deployment topology, or performance target from assumptions. First define a small vertical slice, then measure it.

### Current evidence classification

| Area | Current evidence | Status |
|---|---|---|
| Domain entity families | Identified in Database Analysis Draft 0.2 and SMP | Drafted |
| Relationships and cardinality | Initial rules documented | Drafted; incomplete |
| Record envelope | Proposed fields documented | Drafted |
| Event history | Principles and examples documented | Drafted |
| Jurisdiction and effective time | Requirements documented | Drafted |
| Schema and data dictionary | No approved field-level dictionary or DDL verified | Not implemented |
| ER diagram | No approved ERD verified | Not implemented |
| Migrations | Requirements described; no migration scripts verified | Not implemented |
| Database engine | Not selected by owner | Open decision |
| Backup and restore | Requirements described; no restore evidence verified | Not tested |
| Performance and scale | Measurement plan described; no benchmark evidence verified | Not tested |
| Security and privacy | Design provisions described; no audit evidence verified | Not tested |
| Game/application integration | No running integration evidence verified | Not implemented |

A document's presence in GitHub proves that the document is stored there. It does not prove that its proposed system exists or works.

## 2. Gaps to close before schema implementation

### G1 — Define the first bounded world slice
The current drafts deliberately leave the first region, jurisdiction, characters, and scenario open. This is correct governance, but schema implementation must wait for an owner-approved slice. The slice should be small enough to test end to end while still exercising geography, people, buildings, weather, traffic, government, an incident, response, and recovery.

### G2 — Convert entity names into a data dictionary
For every proposed entity, define:
- Purpose and authoritative owner.
- Immutable primary identifier and identifier format.
- Required and optional attributes, types, units, and allowed values.
- Foreign-key relationships and cardinality.
- Privacy classification and access policy.
- Temporal meaning: event time, valid time, and record time.
- Provenance and approval requirements.
- Retention, correction, archival, and deletion/tombstone behavior.
- Validation rules and test cases.

Do not create a table merely because a noun appears in a planning document. Combine or separate entities only after their lifecycle, ownership, and query needs are understood.

### G3 — Separate identity domains
Keep these identities distinct:
1. Real account identity and authentication references.
2. Player-facing profile.
3. In-world character identity.
4. Simulation-agent identity.
5. Story/canon identity.

A person may control a character, and a character may be represented by an AI simulation agent, but those are relationships—not interchangeable identifiers. The Commander's approved source photograph must be a protected source asset with provenance and owner approval; derivatives must never replace it.

### G4 — Specify temporal and jurisdiction rules
The model must distinguish:
- When an event happened in the simulated world.
- When the system learned or recorded it.
- When a law, policy, role, or relationship was legally or operationally effective.
- When a correction was entered.

A legal lookup must use the relevant place, jurisdiction, and effective date. Real-world legal content requires dated research and review; fictional rules must be visibly labeled fictional. No one global rule should be silently applied to every country or region.

### G5 — Define event and transaction boundaries
For each consequential operation, specify:
- Preconditions and permitted actor.
- Records changed together.
- Event emitted and its unique identifier.
- Idempotency key and duplicate-retry behavior.
- Failure and retry behavior.
- Compensation or correction process.
- Audit evidence and approval requirement.

Use a database transaction for changes that must be atomic. Where external queues or services are involved, evaluate a transactional outbox/inbox pattern. Do not assume exactly-once delivery; design idempotent consumers.

### G6 — Define geography and coordinate contracts
Before spatial data is stored, document coordinate reference system, units, axis order, altitude/elevation convention, geometry validity, precision, boundary semantics, and conversion rules. Directional coverage checks must test spatial completeness and continuity, not simply camera orientation.

### G7 — Define canon, simulation, and generated-content boundaries
Persist a clear status for proposed, simulated, observed, generated, approved, rejected, and corrected information. AI-generated text must not silently update authoritative state, legal facts, Commander identity, or franchise canon. A human-approved change must carry its approval record and source evidence.

### G8 — Define retention and privacy before collecting real-player data
List each personal-data field, why it is necessary, who can access it, how long it is retained, and how deletion or anonymization works. Keep authentication secrets outside the game-world data model and never store private signing keys in the repository. Avoid collecting sensitive real-world traits that are not necessary to operate the experience.

## 3. Proposed domain model — subject to owner review

This is a conceptual grouping, not a finalized table list.

| Domain | Candidate records | Critical relationships |
|---|---|---|
| Identity and access | Account, AuthenticationReference, PlayerProfile, Consent, Role, Permission, Session | Account-to-profile; profile-to-character; role-to-permission |
| World geography | World, Region, Place, Jurisdiction, SpatialCell, Geometry, CoordinateSystem | Region-to-place; place-to-jurisdiction by effective period |
| Society | Character, Household, Community, Organization, Relationship, Occupation, CareerPath, Skill, Qualification | Time-bounded membership, employment, and relationships |
| Environment | Species, Animal, Plant, Tree, Habitat, Ecosystem, Season, WeatherState, WindField, WaterSystem | Organism-to-habitat; environmental condition-to-place and time |
| Built environment | Building, Component, Road, Lane, Intersection, Utility, Facility, Condition, WorkOrder | Infrastructure dependency and lifecycle |
| Governance and justice | GovernmentBody, Law, Policy, Court, Case, Hearing, Decision, Appeal, CustodyEvent, OversightReview | Jurisdiction and effective period; case event history |
| Incident and response | Incident, Hazard, Alert, Assessment, Dispatch, Responder, Qualification, Resource, Shelter, AidDelivery, RecoveryAction | Incident-to-place; dispatch-to-qualified resources |
| Narrative and canon | StoryArc, Film, Episode, Scene, CanonFact, WorldEvent, PlayerChoice, Consequence, ContinuityLink | Approved references to world events; continuity and chronology |
| Assets and rights | SourceAsset, Derivative, Creator, Permission, Approval, Version, Digest, RecoveryCandidate | Derivative-to-exact-source-version; rights and approval |
| Operations | AuditEvent, Migration, BackupRun, RestoreTest, BuildManifest, SecurityFinding | Evidence links to exact versions, actors, and results |

## 4. Common record contract

Use a shared convention or reusable schema component where appropriate. Do not force every field into every table.

| Attribute | Rule |
|---|---|
| id | Immutable, globally unique within the defined ID scheme; never recycled |
| schema_version | Version of the record contract |
| status | Explicit lifecycle state with documented transitions |
| created_at / updated_at | System-recorded UTC timestamps |
| occurred_at | When the represented event occurred, if applicable |
| valid_from / valid_to | Period during which the fact or rule applies |
| source_type / source_id | Origin of the record |
| created_by | Player, approved editor, or service identity |
| approval_state / approved_by | Required for consequential or canonical changes |
| provenance_ref | Link to evidence or source record |
| jurisdiction_id | Required when a legal or policy scope applies |
| correlation_id | Links related operations across services |
| idempotency_key | Prevents duplicate consequential effects |
| privacy_classification | Governs access, logging, and retention |
| change_reason | Explains correction or state transition |

**Time rule:** store timestamps in a consistent machine-readable standard (normally UTC), while preserving the relevant local timezone identifier for schedules and jurisdiction-specific display. Never infer a jurisdiction's legal effective time from a device's current timezone.

## 5. Relationship integrity and deletion rules

1. Every authoritative foreign key must resolve to a valid record or an explicitly defined historical reference.
2. Many-to-many relationships require join records when the relationship has attributes, history, approvals, or validity dates.
3. Time-bounded relationships must prevent unintended overlapping active assignments where exclusivity is required.
4. Historical events and approved canon facts must not disappear through cascading deletion.
5. Account deletion, character retirement, asset retirement, and legal-record retention are separate workflows.
6. Use tombstones or restricted archival records when history must remain consistent but access must be limited.
7. Never reuse a retired identifier.
8. Every cross-domain dependency must identify which service owns the authoritative write.

## 6. Event integrity and replay

For a consequential event, record a stable event ID, event type, schema version, aggregate/entity ID, event time, record time, actor/service, correlation ID, causation reference where applicable, provenance, and payload version.

Required controls:
- Validate the transition before accepting the event.
- Commit the authoritative state change and its event record atomically where possible.
- Use idempotency keys for retried commands.
- Reject stale writes using version checks or another explicit concurrency strategy.
- Record corrections as new, linked events; do not silently rewrite accepted history.
- Make replay deterministic for the bounded set of events that require it.
- Keep presentation-only effects outside the authoritative event ledger.

Do not adopt full event sourcing for every domain by default. Use it where audit, chronology, replay, and correction requirements justify the added complexity.

## 7. Initial bounded test scenario — recommendation only

Proposed proof slice: one small community, one local jurisdiction, a limited road network with a merge, several households and characters, a public building, a habitat, a weather/wind condition, one response organization, and one non-operational emergency followed by humanitarian recovery.

The scenario should prove:
1. Create and validate geography and jurisdiction.
2. Register characters, households, organizations, buildings, roads, and habitat.
3. Record a time-bounded weather and wind condition.
4. Simulate traffic and a safe merge under the selected jurisdiction's rules.
5. Record an incident affecting named places and infrastructure.
6. Assign qualified responders and resources without duplicate dispatch or aid.
7. Record civilian needs, aid delivery, essential-service restoration, and recovery.
8. Preserve event chronology and legal context.
9. Link an approved story reference without changing canon automatically.
10. Save, close, reload, and compare the resulting state and integrity checks.

This scenario is not selected or approved by the owner. Its location, jurisdiction, roles, controls, and story details remain open decisions.

## 8. Verification matrix

| Test ID | Verification | Pass condition | Evidence to retain |
|---|---|---|---|
| DB-001 | Stable identifiers | No duplicate or recycled authoritative IDs | Constraint tests and sample data |
| DB-002 | Referential integrity | Invalid references are rejected | Automated negative tests |
| DB-003 | Temporal ordering | Invalid intervals and impossible chronology are rejected | Boundary test report |
| DB-004 | Jurisdiction lookup | Correct rule version is selected for place and effective date | Dated fixture cases |
| DB-005 | Privacy boundary | Unauthorized role cannot read restricted account data | Access-control test results |
| DB-006 | Canon approval | Generated proposal cannot become canon without authorized approval | Permission and workflow tests |
| DB-007 | Retry safety | Repeated command does not duplicate dispatch, aid, costs, or custody events | Idempotency test report |
| DB-008 | Concurrent updates | Conflicting stale writes are detected and resolved by documented policy | Concurrency test report |
| DB-009 | Event correction | Correction is linked and prior accepted event remains traceable | Audit/event comparison |
| DB-010 | Migration repeatability | Migration detects prior completion and does not corrupt data on retry | Migration logs |
| DB-011 | Backup restore | Restored state passes schema and integrity checks | Restore drill record |
| DB-012 | Spatial validity | Invalid geometry and coordinate metadata are rejected | Spatial test fixtures |
| DB-013 | Simulation replay | Same versioned inputs produce the defined repeatable outcome where determinism is required | Replay comparison |
| DB-014 | Offline conflict | Reconnection follows a documented conflict policy without silent data loss | Device/network test |
| DB-015 | Load behavior | Approved workload meets owner-approved latency and throughput targets | Reproducible benchmark |
| DB-016 | Data minimization | Only approved fields are collected and retained | Data inventory and privacy review |
| DB-017 | Asset provenance | Every derivative resolves to the exact source version and approval | Asset manifest and digest report |
| DB-018 | Recovery ledger | Missing, disputed, and recovered artifacts remain distinguishable | Recovery register audit |

A test is **PASS**, **FAIL**, **BLOCKED**, or **NOT RUN**. Missing evidence is not a pass.

## 9. Migration and recovery controls

Each schema migration must include:
- Unique sequential or otherwise unambiguous version.
- Purpose, author, source commit, and date.
- Preconditions and postconditions.
- Expected data impact and compatibility window.
- Backup requirement and restore reference.
- Validation queries and expected results.
- Rollback or forward-repair procedure.
- Test result and approval record.

Before migration: snapshot and verify the source. After migration: verify counts, constraints, key queries, critical relationships, and application compatibility. Test restoration from the actual backup. A backup job reporting success is not proof that restoration works.

For V55, V62, and reported V63/R2: keep historical identity and evidence separate from all rewrites. Hash exact recovered files before opening or transforming them. Preserve originals byte-for-byte. Compare rewrites and originals using explicit diffs and a conflict register. Integrate only supported changes through traceable commits after verification. No current evidence in this document establishes recovery of the historic V63/R2 source ZIP.

## 10. Security and operational checks

Before production consideration, add:
- Threat model covering account takeover, privilege escalation, malicious player content, prompt injection, service-to-service trust, data exfiltration, dependency compromise, update tampering, and denial of service.
- Role/action matrix for every authoritative write.
- Secret scanning and dependency/license review.
- Audit log access and tamper-resistance review.
- Retention and deletion verification.
- Backup-key custody and restore access review.
- Abuse-case tests for AI tools and generated world changes.
- Incident response and rollback rehearsal.

Do not promise perfect security. Publish only evidence-backed coverage, open risks, and remediation status.

## 11. Decisions reserved for the project owner

No assumption in this draft selects:
- First playable location or jurisdiction.
- First scenario, player role, or control scheme.
- Database engine, hosting model, or game engine.
- Global concurrency, availability, latency, or recovery objectives.
- Data retention periods or moderation authority.
- Which environmental interactions are simulated first.
- Which legal systems are represented first.
- When any proposed schema becomes approved or production-ready.

## 12. Next controlled steps

1. Review this gap analysis against Database Analysis Draft 0.2 and the SMP.
2. Create a conceptual ERD and field-level data dictionary from the owner-approved bounded slice.
3. Record open decisions and architecture decisions separately.
4. Draft schema and migrations only after the owner approves the slice and technology constraints.
5. Implement automated tests before loading meaningful project data.
6. Run the restore, privacy, jurisdiction, event-retry, and integration tests.
7. Update this document with evidence and exact commit references; never promote a draft to verified status without proof.

**Governing rule:** Preserve first. Verify second. Integrate third. Expand carefully. The project owner retains final authority.
