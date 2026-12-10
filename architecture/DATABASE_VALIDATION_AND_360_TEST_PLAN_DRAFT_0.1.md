# FIVE-MILE GHOST — Database Validation and 360-Degree Living-World Test Plan

**Status:** Draft 0.1 — proposed verification plan; no database engine or live simulation is claimed to be implemented.  
**Authority:** The project owner retains final authority.  
**Parent:** `architecture/DATABASE_ANALYSIS_DRAFT_0.2.md`  
**Purpose:** Turn the proposed data architecture into measurable, bounded verification work without prematurely selecting a database vendor.

## 1. Validation principle

Validate a small, representative region and scenario end to end before claiming global scale. A 360-degree world is not proven by four camera directions or a large list of entity types. It is proven by consistent records, spatial coverage, connected causal behavior, persistence, recovery, and measured tests across a declared area and resolution.

Every test report must identify its region, scenario, schema version, simulation version, test-data version, date, result, evidence, known limitations, and reviewer.

## 2. Database design evidence required before implementation

Create and review:
- A data dictionary for each entity, field, type, unit, nullability, and meaning.
- A relationship catalog with cardinality and ownership of authoritative fields.
- Primary-key, foreign-key, uniqueness, check, and temporal constraints.
- A jurisdiction and effective-date model for laws, policies, and procedures.
- A provenance model distinguishing observed, authored, simulated, generated, proposed, and owner-approved data.
- A retention, privacy, access-control, and deletion policy.
- A schema migration plan with compatibility and rollback rules.
- Representative synthetic test data with documented generation rules.
- A backup, restore, and disaster-recovery procedure.

Do not select a vendor solely because it advertises scale. Compare candidates against measured spatial queries, temporal history, transaction integrity, migration effort, operational complexity, cost, exportability, and Android/network constraints.

## 3. Core integrity tests

| Test family | Minimum checks | Required evidence |
|---|---|---|
| Identity | Stable non-recycled IDs; account, character, simulation, and canon identities separated | Constraint tests and access-boundary tests |
| Relationships | No orphaned references; valid cardinality; controlled deletion or archival | Referential-integrity report |
| Time | Event time distinct from record time; valid effective periods; timezone handling | Boundary and chronology tests |
| Jurisdiction | Every applicable rule resolves to the correct jurisdiction and effective date | Rule-resolution test cases |
| Provenance | Consequential records identify source, version, approval state, and evidence | Provenance completeness report |
| History | Corrections append traceable amendments; no silent rewrite of consequential history | Before/after audit and replay |
| Privacy | Real-account personal data isolated from public world data | Permission tests and data-flow review |
| Migration | Old supported data upgrades deterministically; failed migration leaves recoverable state | Migration and rollback results |
| Recovery | Backups restore to a declared recovery point and time objective | Recorded restore drill |
| Concurrency | Conflicting writes resolve consistently; retries do not duplicate events | Race, idempotency, and replay tests |

## 4. Connected living-world scenarios

Test interactions, not isolated props. At minimum, define scenarios covering:

### People and daily life
A household's routine interacts with work schedules, transportation, education, public services, relationships, and local events. A change in one system should update only the dependent records that the rules authorize.

### Buildings and infrastructure
A building has location, purpose, occupancy rules, entrances, accessibility, utilities, maintenance state, and jurisdiction. A storm or utility interruption affects only modeled dependencies and produces traceable consequences.

### Animals, trees, and ecology
Species and habitats have appropriate environmental requirements, seasonal behavior, and resource relationships. Trees and vegetation respond to documented wind, weather, season, damage, and maintenance rules. Avoid treating living things as interchangeable decorative objects.

### Wind and weather
Weather state has location, time, source or simulation provenance, and bounded effects. Wind may affect vegetation, visibility, travel, structures, and emergency operations only through explicit rules. Visual effects must not invent authoritative physical outcomes.

### Catastrophes and recovery
An incident links its cause, affected places and people, warnings where applicable, response resources, public information, infrastructure effects, losses, recovery actions, and long-term changes. Replaying the same declared inputs should produce consistent rule outcomes within the specified deterministic boundaries.

### Government and law
A legal or public decision identifies its issuing authority, jurisdiction, source, version, publication date, effective period, affected process, review route, and appeal path. Never apply one country's law as a universal rule.

### Response-team education
A scenario defines learning purpose, player role, safe decisions, resource constraints, coordination, humanitarian outcomes, debrief, and measurable comprehension. The experience teaches awareness and responsible choices without becoming a real-world operational harm manual.

## 5. North, south, east, west, and full-area coverage

For a bounded test region:
1. Declare coordinate reference, units, map bounds, elevation model, and tested resolution.
2. Divide the region into documented spatial cells or sectors.
3. Scan north, south, east, and west boundaries and the interior, including transitions between cells.
4. Check roads, lanes, buildings, entrances, accessible paths, utilities, public facilities, habitats, water, vegetation, and jurisdiction boundaries.
5. Check overlaps, gaps, duplicate identities, invalid geometry, missing links, and conflicting ownership.
6. Test indoor/outdoor, surface/underground, elevation, streaming, occlusion, and save/reload transitions where in scope.
7. Record every missing item, severity, evidence, owner, and disposition.

A successful test certifies only the declared region, resolution, version, and test coverage. It does not certify the entire planet.

## 6. Traffic and merging integration

Traffic records must connect road geometry, lanes, signals, right-of-way, vehicle state, pedestrians, cyclists, weather, incidents, emergency access, and jurisdiction-specific rules.

Test light, medium, and heavy traffic; short and long merge lanes; queues; lane closures; weather; vulnerable road users; emergency access; and network interruption. Measure collision and near-miss events, unsafe gaps, abrupt braking, deadlocks, throughput, and rule compliance. Visual animation must follow authoritative simulation state.

## 7. AI authority and canon boundary

AI-generated dialogue, summaries, predictions, or proposed world events must be labeled as generated or proposed. They cannot silently alter approved canon, Commander identity, legal records, player ownership, or other protected authoritative state.

Every AI-enabled action must define:
- Allowed inputs and data classification.
- Allowed tools and operations.
- Explicit prohibited operations.
- Human approval requirements.
- Audit and provenance fields.
- Rate, time, and resource limits.
- Failure behavior and rollback or compensation.
- Tests for prompt injection, malformed output, conflicting facts, and unsafe requests.

## 8. Performance and scale evidence

Set measurable targets only after selecting a bounded prototype workload. Record:
- Entity counts and active simulation density.
- Spatial query latency at stated percentiles.
- Read/write throughput and contention.
- Save/load and migration duration.
- Memory, CPU, network, and storage use.
- Update frequency and simulation-step duration.
- Recovery time and acceptable data-loss window.
- Behavior quality and test coverage.

Use staged load tests and document hardware, network conditions, dataset, software versions, and test method. Do not extrapolate a small test into a claim of billions of simultaneous players or worldwide fidelity without a validated scaling model and evidence.

## 9. Required test report statuses

Use only:
- **PASS:** Test ran and met its stated acceptance criteria.
- **FAIL:** Test ran and did not meet criteria.
- **BLOCKED:** Test could not run because a dependency or decision is missing.
- **NOT RUN:** No execution evidence exists.
- **NOT APPLICABLE:** Reason is documented and reviewed.

Never convert a draft, code review, or successful launch into a passed system test.

## 10. Recommended first database proof

Use one small fictional district with:
- A limited set of households, people, occupations, and public services.
- A road network with one controlled merging location.
- A small set of buildings, utilities, trees, animals, and habitats.
- One weather and wind event.
- One jurisdiction with dated traffic and public-safety rules.
- One emergency incident, response coordination, humanitarian action, and recovery sequence.

Prove identity, relationships, event history, causal updates, permissions, save/reload, migration, and restore. Only then expand the model and workload.

**Completion standard:** A schema document is not a database. A test plan is not a test result. A successful bounded prototype is evidence for the next expansion decision, not proof of global readiness.
