# FIVE-MILE GHOST — Database Integrity, Recovery, and Cross-System Audit Addendum
**Status:** Draft 0.1 — additive audit specification; not implemented or tested.  
**Branch:** `analysis/database-integrity-audit-0.1`  
**Authority:** The project owner retains final authority over every project decision.  
**Relationship:** Supplements Database Analysis Draft 0.2, Data Dictionary Draft 0.1, the SMP, Auxiliary Systems Register, Traffic and Mobility Rules, and Source/Binary Architecture. It does not replace or authenticate V-series originals, including V63/R2.

## 1. Purpose and audit conclusion

The current conceptual architecture has a strong foundation: stable identities, provenance, temporal records, jurisdiction-specific rules, append-only correction history, privacy boundaries, and separation of authoritative state from caches and generated narrative.

The next database risk is not a shortage of entity names. It is inconsistency when one event affects many connected systems. A catastrophe, for example, may affect people, households, buildings, utilities, roads, animals, trees, habitats, government services, response resources, legal proceedings, and story continuity. Those effects must remain linked, ordered, attributable, and recoverable.

**Recommendation:** Treat cross-domain consistency, provenance, migration safety, and tested restoration as first-class database requirements before selecting a database product or writing production migrations.

No live database, production schema, migration, or restore test is evidenced by this addendum.

## 2. Required separation of truth

Every fact entering the system must be classified before it can influence authoritative state.

| Class | Meaning | Permitted effect |
|---|---|---|
| Observed | Recorded from an identified observation or supplied source | May enter a review/staging path; authority depends on source and policy |
| Simulated | Produced by a versioned simulation rule and known inputs | May update the bounded simulation state under its approved rules |
| AI-proposed | Generated suggestion, dialogue, inference, or draft | Cannot silently change authoritative state or canon |
| Player-submitted | Supplied by a player | Must pass validation, permissions, moderation, and applicable approval |
| Owner-approved | Explicitly approved by the project owner or delegated authority within scope | May become authoritative within that approval's exact scope |
| Derived | Calculated from other records | Must retain input references, calculation/version, and rebuild instructions |
| Historical-original | Authenticated preserved source artifact | Immutable evidence; never silently rewritten |

A record must not change classification merely because it has been copied into another table, summarized by AI, or displayed in a user interface.

## 3. Cross-domain event consistency

Use a common event envelope for consequential world events:

- immutable event ID and event type;
- schema and simulation-rule version;
- event time and database-recorded time;
- spatial scope and coordinate reference;
- jurisdiction and applicable effective-date context;
- actor/service identity and authorization context;
- source classification and provenance references;
- correlation and idempotency keys;
- affected entity references;
- approval state where required;
- correction/supersession lineage.

For a multi-system event, define a coordinator or reliable event/outbox workflow. Do not assume a single transaction can safely span every future service or region. Each consumer must be idempotent, track its processing state, and support retry without duplicating consequences.

A partial failure must be visible. The system must not report a humanitarian delivery, utility restoration, legal status change, or story-canon update as complete until its authoritative owner has confirmed the relevant state transition.

### Required invariants

1. One accepted event ID cannot produce duplicate consequential effects.
2. Every affected entity reference resolves or is explicitly marked unavailable with a reason.
3. Event time, record time, simulation time, and legal effective time are never silently conflated.
4. Corrections preserve the prior accepted record and link the correction to it.
5. A jurisdictional rule is selected by both geographic scope and effective date.
6. Generated proposals cannot grant permissions, impose legal outcomes, alter protected identity, or approve canon.
7. A recovery operation must reconcile the same asset/service records changed by the incident.
8. A cache or read model can be rebuilt from authoritative data and accepted events.
9. Cross-region handoffs preserve event identity, ordering metadata, provenance, and deduplication.
10. Every state transition has an authorized actor or service and a documented rule.

## 4. Recovery and migration pipeline

All recovery and rewrite work must use a staged pipeline. Original material is never the working copy.

**Stage A — Intake**
- Record where the candidate came from, when it was received, its original filename, size, and available metadata.
- Preserve the received bytes unchanged.
- Compute a cryptographic digest and record the tool/version used.
- Assign a recovery-candidate ID and an evidence status.

**Stage B — Classification**
- Classify as authenticated original, unverified candidate, derivative, rewrite, report, or unknown.
- Record known version claims separately from verified version identity.
- Never infer that a filename proves authenticity.

**Stage C — Structural inspection**
- Identify file type, encoding, archive members, schemas, manifests, embedded assets, references, and dependencies.
- Detect duplicate paths, missing members, malformed records, broken references, and suspicious size or type mismatches.
- Keep inspection read-only against the preserved candidate.

**Stage D — Staging and mapping**
- Load data into an isolated staging area, never directly into authoritative tables.
- Map source fields to target fields with explicit transformation rules.
- Record every dropped, defaulted, normalized, split, merged, or unresolved field.
- Quarantine ambiguous or conflicting records for review.

**Stage E — Validation**
- Check primary/foreign keys, uniqueness, required fields, enumerations, units, coordinate references, date ranges, referential integrity, and domain invariants.
- Compare record counts and content digests where meaningful.
- Validate media references and rights/provenance links.
- Produce a machine-readable and human-readable exception report.

**Stage F — Reconciliation**
- Compare candidate records against the current baseline and other candidates.
- Distinguish exact matches, additive records, conflicting versions, missing records, and unsupported claims.
- Do not resolve conflicts by silently choosing the newest timestamp or largest file.
- Preserve unresolved conflicts for owner decision when they affect canon, identity, rights, or other reserved matters.

**Stage G — Integration proposal**
- Generate a proposed change set and rollback plan.
- Apply only to a disposable test copy first.
- Verify migrations in both forward and recovery directions where technically possible.
- Require explicit approval for changes affecting protected assets, canon, owner-reserved decisions, or production state.

**Stage H — Evidence and closure**
- Store source digest, mapping version, transformation log, test evidence, reviewer/approval reference, resulting commit, and unresolved issues.
- Mark a candidate integrated only after all required checks pass.
- Keep the original preserved regardless of integration outcome.

## 5. Data-quality controls by world domain

| Domain | Integrity checks |
|---|---|
| People and households | Stable fictional identity; time-bounded membership; no accidental merge of distinct people; privacy boundary maintained |
| Careers and education | Prerequisites, qualifications, dates, and opportunity history are coherent; no stereotype-driven assignment |
| Buildings and utilities | Building lifecycle, occupancy, maintenance, outage, repair, and restoration events reconcile |
| Roads and traffic | Lane graph connectivity, legal movement, junction topology, merge geometry, signal state, and incident history reconcile |
| Animals and plants | Species/habitat compatibility is versioned and bounded; migration, season, water, and environmental changes have traceable causes |
| Weather and wind | Units, time, spatial extent, source/model version, and confidence are recorded; visual effects do not invent authoritative conditions |
| Government and law | Jurisdiction, issuing authority, citation, effective interval, supersession, appeal, and review links are complete |
| Incidents and humanitarian response | Need, resource, dispatch, delivery, service restoration, and after-action records reconcile without duplicate aid |
| Story and canon | Every approved fact has authority/provenance; story references do not silently mutate simulation state |
| Protected assets | Original digest, rights/provenance, approval, derivative lineage, and access history are retained |

## 6. Traffic as executable rules, not scenery

The existing Traffic and Mobility Rules Draft 0.1 correctly treats merging as a coordinated decision involving road geometry, vehicle state, safe gaps, local law, and changing conditions.

Before implementation, add explicit data contracts for:
- lane graph and permitted lane transitions;
- merge-zone boundaries and priority configuration;
- vehicle dimensions, speed, acceleration limits, and braking model;
- driver-policy version and decision inputs;
- right-of-way rule source and jurisdiction effective period;
- pedestrian/cyclist crossing conflict zones;
- weather/visibility/road-surface state;
- emergency-vehicle priority request and safe-yield state;
- simulation tick, deterministic ordering, and replay seed/state;
- collision, near-miss, deadlock, and blocked-merge event records.

Do not encode one country's merge convention as a universal rule. The rendering layer must display the result of the authoritative traffic simulation, not create a second competing version of traffic truth.

Minimum merge acceptance tests should include simultaneous arrivals, an occupied target gap, abrupt speed changes, a lane closure, poor visibility, pedestrian conflict, emergency access, paused/restarted simulation, duplicate event delivery, and replay from the same recorded initial state. Each test needs measurable safety and plausibility criteria before it can pass.

## 7. 360-degree world integrity and boundary checks

A north/south/east/west review must be a repeatable coverage test, not a claim that four camera views prove the world is complete.

For each bounded test region, record:
- exact tested bounds, coordinate reference, elevation range, and resolution;
- cardinal and intermediate sectors;
- neighboring-region edge overlap and streaming handoff;
- terrain, roads, lanes, buildings, entrances, indoor/outdoor transitions;
- accessible routes, utilities, water, vegetation, habitats, and wildlife;
- weather/wind continuity and time-step consistency;
- jurisdiction boundaries and rule transitions;
- collision, visibility, navigation, save/load, and event continuity;
- defects, severity, evidence, and retest status.

A passing report applies only to the tested region, version, resolution, and scenarios. It must never be represented as proof that every place in the world is complete.

## 8. Security, privacy, and protected Commander identity

- Keep real account credentials and private contact information outside public in-world records.
- Use least privilege and deny-by-default access for protected source assets.
- Log access to, export of, or attempted alteration of protected identity assets.
- Preserve the approved Commander photograph byte-for-byte with its provenance and digest when the original is available.
- No replacement or recasting before the project owner authorizes retirement.
- Any crop, animation, render, or other derivative is a separate asset with its own digest and approval; it is not the original.
- Never invent a missing Commander source image or claim that a derivative is the approved source.
- Keep secrets and private signing keys out of source control.

## 9. Proposed database verification matrix — not yet run

| ID | Test | Pass evidence |
|---|---|---|
| AUD-DB-01 | Duplicate event delivery | Exactly one consequential state change |
| AUD-DB-02 | Partial cross-system failure | Failed consumer visible; safe retry completes without duplication |
| AUD-DB-03 | Correction of accepted history | Original retained; amendment linked and auditable |
| AUD-DB-04 | Effective-dated law lookup | Correct jurisdiction/version at each tested date |
| AUD-DB-05 | Migration on a copy | Repeatable result, recorded mapping, no unexplained loss |
| AUD-DB-06 | Backup restoration | Restored data matches recorded integrity checks |
| AUD-DB-07 | Unauthorized protected-asset access | Denied and recorded; no asset disclosure |
| AUD-DB-08 | AI proposal without approval | No authoritative state or canon mutation |
| AUD-DB-09 | Cross-region event handoff | Stable identity, order metadata, provenance, and deduplication retained |
| AUD-DB-10 | 360-degree boundary scan | Exact coverage and gaps reported for tested region |
| AUD-DB-11 | Human/ecology/infrastructure incident | Linked effects reconcile across all affected domains |
| AUD-DB-12 | Traffic merge replay | Same recorded inputs/rule version produce the defined deterministic result |
| AUD-DB-13 | Cache rebuild | Rebuilt projection matches authoritative source within defined tolerance |
| AUD-DB-14 | Privacy negative test | Restricted fields unavailable to unauthorized roles |
| AUD-DB-15 | Commander identity change attempt | Rejected absent owner-authorized retirement/change approval |

No test above is claimed to have run. A test result must include test version, environment, input fixture, expected result, actual result, logs/evidence, and pass/fail/blocked/not-run status.

## 10. Decisions deliberately left open

The following require owner direction or measured prototype evidence and are not silently selected here:
- first playable region, jurisdiction, and scenario;
- database and game-engine products;
- physical schema and migration language;
- simulated versus presentation-only detail in the first slice;
- concurrency, latency, availability, retention, and recovery targets;
- production hosting and cost limits;
- final approval roles and delegated authority;
- any production, film, or broadcast schedule.

## 11. Immediate next work

1. Reconcile this addendum against the current database analysis and data dictionary.
2. Build a traceability matrix linking each owner requirement to its data entities, responsible system, security class, and acceptance test.
3. Resolve duplicate or inconsistent entity definitions in a new additive revision.
4. Produce a conceptual relationship model only after entity ownership and cardinalities are reconciled.
5. Keep executable schema and migrations gated on an owner-approved bounded scenario and jurisdiction.
6. Continue the historical recovery ledger for V55, V17, V62, and the still-unverified original V63/R2.
7. Integrate recovered originals only after byte-preserving intake, provenance review, digest verification, comparison, and traceable approval.

**Governing sequence: Preserve first. Analyze second. Verify third. Integrate fourth. Expand carefully. The project owner retains final authority.**
