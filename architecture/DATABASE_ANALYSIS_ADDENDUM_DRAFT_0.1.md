# FIVE-MILE GHOST — Database Analysis Addendum: Cross-System Integrity and Verification
**Status:** Draft 0.1 — additive to DATABASE_ANALYSIS_DRAFT_0.2.md; not an implemented schema or database.  
**Authority:** Project owner retains final authority.  
**Branch:** five-mile-ghost/owner-directive-2026-12-10

## 1. Why this addendum exists
The existing database draft defines major entity families and data principles. This addendum strengthens the rules needed to keep a large living world coherent across geography, people, buildings, animals, weather, traffic, government, law, emergencies, recovery, and franchise continuity.

It does not replace Draft 0.1 or 0.2, and it is not a recovered historic original.

## 2. System-of-record ownership
Every persistent fact must have one declared authoritative owner. Other services may maintain projections or caches, but they must not silently become competing sources of truth.

| Fact family | Authoritative owner | Permitted derived views |
|---|---|---|
| Account and access | Identity/access service | Session and authorization caches |
| Character and household state | Character/world-state service | Nearby-player and social views |
| Geography and jurisdiction | World geography registry | Spatial indexes and map tiles |
| Buildings and utilities | Infrastructure service | Rendering, routing, and status dashboards |
| Weather and ecology | Environment simulation service | Visual effects and forecast-like displays |
| Road and vehicle state | Traffic/mobility simulation | Rendering, traffic maps, analytics |
| Laws and legal cases | Governance/legal simulation | Search, timeline, and educational views |
| Incident and aid delivery | Response/recovery service | Public status boards and story summaries |
| Canon and approved story facts | Canon registry with owner approval | Episode guides and narrative retrieval |
| Source files and provenance | Source/asset registry | Search indexes and preview derivatives |

If two services disagree, the system must expose the conflict and invoke a documented reconciliation process. Do not select a winner based solely on whichever update arrived last.

## 3. Event identity and cross-service consistency
Every consequential event must have:
- immutable event ID;
- event type and schema version;
- occurred-at time and recorded-at time;
- affected entity IDs and jurisdiction context where relevant;
- producer service and simulation/build version;
- correlation ID for related work;
- idempotency key for retry protection;
- provenance and approval state;
- correction/supersession link when applicable.

For cross-service workflows, use an outbox/inbox or equivalent reliable delivery pattern. Consumers must deduplicate by event ID or idempotency key. Define retry limits, dead-letter handling, replay permissions, and operator-visible failure states. A retry must not deliver duplicate humanitarian supplies, charge a player twice, create duplicate custody events, or repeat a consequential world transition.

## 4. Time, geography, and legal validity
Store unambiguous machine timestamps and separately represent local display time and time zone. Distinguish event time, record time, simulation tick, and legal effective period. Handle daylight-saving transitions without ambiguity.

Spatial records must declare coordinate reference system, units, geometry type, precision, and validity. Jurisdiction boundaries are versioned and effective-dated. When a place lies near or across a boundary, the system must resolve the applicable authority using explicit rules and preserve the resolution evidence.

A law lookup must return the jurisdiction, legal instrument, version, effective interval, and source. If no verified rule applies, return an explicit unknown/unavailable result rather than inventing a rule.

## 5. Human, animal, and environment data quality
Do not store transient visual details as permanent biological or personal facts. Separate observed, authored, simulated, estimated, and generated values. Estimated values require confidence or quality metadata where meaningful. Species, habitat, weather, wind, tree, and animal interactions must use declared bounded models and must not imply scientific precision beyond validation.

People and communities require privacy classification, access control, retention rules, and safe defaults. Sensitive personal data must not be inferred or exposed merely because a character model or narrative generator can produce plausible text.

## 6. Law, justice, and humanitarian integrity
Legal records must preserve due-process stages and allow correction, appeal, and oversight. A generated allegation is not a proven fact. A charge, court decision, custody event, and conviction are distinct record types and must never be conflated.

Humanitarian need, resource reservation, dispatch, delivery, and receipt are distinct states. A supply is not counted as delivered merely because it was dispatched. Record quantity, unit, destination, responsible actor, time, and delivery confirmation. Failed deliveries remain visible for recovery and reconciliation.

## 7. Canon and Commander protection
The Commander's approved source photograph and identity must be registered as a protected source asset with immutable source digest, provenance, access controls, and an explicit no-replacement-before-retirement rule. Derivatives, crops, compression, or display variants must not overwrite the protected source. Any future retirement or successor decision requires explicit project-owner authorization.

AI-generated story text, character dialogue, summaries, and world events remain proposals until approved through the canon governance process. Every approved canon fact must link to its source evidence, approver, date, and change record.

## 8. Recovery and anti-corruption provisions
- Keep immutable or write-protected backups of source assets and release evidence.
- Keep backup credentials and signing keys outside source control.
- Record cryptographic digests for source files, archives, database exports, and release artifacts.
- Test restores into an isolated environment and compare record counts, constraints, and representative content.
- Maintain schema migration manifests with preconditions, postconditions, rollback/forward-repair strategy, and source commit.
- Reconcile database snapshots with event history; unexplained divergence blocks acceptance.
- Preserve corrupted or suspicious artifacts as evidence; do not repair them in place.
- Maintain a recovery candidate ledger with original location, acquisition method, digest, provenance, confidence, and verification result.

## 9. Required database test families
1. Referential integrity and stable-ID uniqueness.
2. Time-zone, daylight-saving, event-time, and legal-effective-date boundaries.
3. Spatial geometry, jurisdiction borders, and four-direction coverage.
4. Event replay, idempotency, out-of-order delivery, and duplicate suppression.
5. Service outage, queue backlog, retry exhaustion, and recovery.
6. Privacy access-denial and role-separation tests.
7. Generated-content approval and canon immutability.
8. Building/utility dependency and repair-state consistency.
9. Weather/ecology/traffic interaction and simulation-version replay.
10. Incident, dispatch, aid delivery, reunification, and recovery accounting.
11. Backup restore, schema migration, and snapshot/event reconciliation.
12. Offline synchronization and conflicting edits.

## 10. Decision gates before SQL or production implementation
The following remain owner-reserved or evidence-dependent: first playable region; initial jurisdiction; engine and database vendor; online/offline scope; target concurrency and service objectives; privacy/retention policy; legal-content policy; and whether to use event sourcing for any domain.

Do not produce a large production schema before these decisions and the first bounded proof are approved. A conceptual ERD and data dictionary may be prepared from the current model, but they must remain drafts until reviewed.

## 11. Status and next actions
**Reviewed:** DATABASE_ANALYSIS_DRAFT_0.2.md, SUPREME_MASTER_PLAN_DRAFT_0.1.md, FILM_UNIVERSE_CONTINUITY_DRAFT_0.1.md, and TRAFFIC_AND_MOBILITY_RULES_DRAFT_0.1.md in the accessible repository.  
**Added:** cross-system integrity and verification provisions in this document.  
**Not established:** running database, SQL schema, ERD implementation, migration tests, backup restoration, security audit, performance benchmark, or recovery of V63/R2.

Next: compare the data dictionary with this addendum; produce a traceable conceptual ERD; define the first bounded scenario and test data; then seek owner approval before committing to a production database engine or schema.

**Governing sequence:** Preserve evidence. Define ownership. Validate relationships. Test failure and recovery. Integrate only verified changes.
