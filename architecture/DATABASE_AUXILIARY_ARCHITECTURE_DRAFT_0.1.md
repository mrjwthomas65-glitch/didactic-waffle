# FIVE-MILE GHOST — Database, Integration Traffic & Auxiliary Architecture
**Document status:** Draft 0.1 — additive architecture proposal; not production implementation  
**Branch:** work/database-auxiliary-smp-expansion-2026-12-09  
**Authority:** Project owner retains final authority.  
**Working tools:** ChatGPT and GitHub only.  
**Preservation rule:** No original file, asset, binary, branch, or history may be overwritten or silently replaced.

## 1. Purpose and boundary
This document extends the Supreme Master Plan with a traceable database and auxiliary-system design. It is a design baseline for review, not proof that a database or game system has been implemented. It must be reconciled with recovered V55/V61/V62/V63/R2 materials before any production migration.

The world is a connected 360-degree simulation: north, south, east, west, above, below, indoors, outdoors, and across time. Directional coverage is a design and test discipline, not a claim that every world location is already simulated.

## 2. Database design principles
1. **One authoritative fact:** each important fact has one defined system of record.
2. **Stable identity:** persistent entities use immutable IDs; names and display labels may change.
3. **History, not silent replacement:** consequential state changes are recorded as events or versioned records.
4. **Separation of concerns:** canonical state, generated suggestions, caches, analytics, and logs are separate.
5. **Provenance:** record source, creator, permission, approval, version, and checksum for project assets and canonical content.
6. **Privacy by design:** collect only what a feature needs; define purpose, access, retention, deletion, and appeal.
7. **Jurisdiction awareness:** laws and public institutions vary by place and time. A rule must be attached to a jurisdiction and effective period.
8. **AI is not authority:** generated dialogue or narrative cannot silently change law, canon, player identity, records, or world state.
9. **Recoverability:** migrations, backups, restore tests, and rollback plans are mandatory.
10. **Owner authority:** any reserved creative or identity decision remains open until the owner decides it.

## 3. Proposed logical domains
- **Identity & access:** player, account, consent, role, permission, session, security event.
- **Geography:** world region, location, boundary, route, climate zone, jurisdiction.
- **Society:** person/character, household, organization, occupation, relationship, community.
- **Environment:** species, animal, plant, tree, habitat, season, weather observation, wind field, water body, ecological event.
- **Built world:** building, parcel, road, utility, transport asset, maintenance task, damage assessment.
- **Government & law:** jurisdiction, law, policy, institution, case, proceeding, decision, appeal, effective date.
- **Response operations:** incident, alert, dispatch, response unit, responder, resource, shelter, medical encounter, recovery action.
- **Narrative & continuity:** story event, objective, choice, consequence, character arc, location appearance, canon entry, continuity link.
- **Education & training:** learning objective, scenario, competency, practice record, debrief, source reference.
- **Media & rights:** film/episode, season, release window, repeat schedule, script version, asset, rights record, approval.
- **Provenance & change control:** source item, checksum, version, migration, approval, audit event, recovery checkpoint.

## 4. Core relationship model
- A **world region** contains locations; locations may be nested and may overlap jurisdiction boundaries.
- A **jurisdiction** governs a location for a defined effective period; laws belong to jurisdictions and carry effective dates and version history.
- A **character** may belong to households, organizations, occupations, and relationships over time.
- A **building** occupies a location and may depend on utilities, roads, communications, and maintenance.
- **Weather and environmental events** affect locations and entities through time-bounded impact records.
- An **incident** affects one or more locations and creates linked alerts, dispatches, responders, resources, shelter actions, medical encounters, damage assessments, and recovery tasks.
- A **story event** references the underlying world events and approved canon, but does not duplicate or overwrite authoritative world facts.
- An **episode** references story events, character arcs, locations, and continuity entries; its broadcast and repeat windows are schedule records, not story canon.
- Every source asset and canonical record links to provenance and approval records where applicable.

## 5. Event lifecycle and persistent consequences
Use a documented event lifecycle:
**proposed → validated → authorized → active → contained/stabilized → recovery → reviewed → archived**.
Not every event uses every state. State transitions require explicit rules and timestamps.

Each significant event records:
- unique event ID, event type, source, confidence, jurisdiction, and affected locations;
- start/end or observed time, severity and uncertainty;
- affected people, buildings, animals, trees, utilities, services, and infrastructure where known;
- response actions, resources, decisions, and responsible organizations;
- short- and long-term consequences;
- recovery work, accountability, lessons learned, and unresolved issues.

Unknown information remains unknown. Do not invent missing casualties, legal outcomes, damage, or personal histories. Use confidence and provenance fields.

## 6. Merging traffic: controlled integration contract
" Merging traffic " means controlled movement of changes among code, databases, simulation services, content, and releases. It does not mean overwriting records indiscriminately.

Every integration must have:
1. A named source and destination, owner, purpose, and change ticket.
2. A versioned interface or schema contract.
3. A compatibility check and dependency map.
4. A dry run against a copy or staging environment.
5. A migration plan with preconditions, expected row counts, validation queries, and rollback.
6. Idempotency keys for retryable messages; duplicate delivery must not duplicate a consequential action.
7. Ordering and conflict rules for concurrent changes.
8. Audit logs and correlation IDs across services.
9. A reconciliation report identifying accepted, rejected, deferred, and conflicting records.
10. Explicit approval before production or canonical-canon changes.

Never use destructive merge strategies against historic source material. Preserve original snapshots and hashes before integration.

## 7. Auxiliary systems register
Each auxiliary system must have a defined owner, data classification, dependencies, failure behavior, recovery objective, and acceptance tests.

| System | Purpose | Failure-safe behavior |
|---|---|---|
| Communications & dispatch | Route alerts and coordinate responders | Queue safely; show stale status; avoid false dispatch confirmation |
| Localization | Language, regional formats, culturally reviewed text | Fall back clearly; never silently change legal meaning |
| Accessibility | Readability, captions, controls, assistive support | Preserve accessible alternatives |
| Moderation & player safety | Reduce harassment, abuse, cheating, and harmful content | Escalate uncertain high-impact cases to human review |
| Save-state & continuity | Preserve player/world progress | Versioned saves, integrity checks, recoverable checkpoints |
| Telemetry & diagnostics | Find crashes and performance problems | Minimize personal data; consent and retention controls |
| Content delivery | Deliver approved assets and episodes | Verify signatures and versions; reject tampered packages |
| Operations dashboard | Show system health and incident status | Mark stale or missing data visibly |
| Backup & disaster recovery | Restore services and canonical records | Regular isolated backups and proven restore procedures |
| AI orchestration | NPCs, language support, simulation assistance | Tool allowlists, bounded permissions, provenance, human gates |

## 8. Realistic world simulation coverage
A world tick or scenario update should evaluate interacting systems, not isolated scenery:
- People: routines, work, family/community ties, needs, mobility, services, and lawful choices.
- Buildings: occupancy, access, utilities, wear, maintenance, damage, and repair.
- Animals and plants: habitat, food/water, migration or movement, health, seasons, and human impact.
- Trees and vegetation: growth, wind exposure, drought, disease, fire risk, and restoration.
- Wind and weather: direction, speed, precipitation, temperature, visibility, forecast uncertainty, and local effects.
- Catastrophes: warnings, evacuation, shelter, emergency response, infrastructure failure, recovery, and long-term adaptation.
- Government and law: jurisdiction-specific rules, due process, public accountability, and changing policies.
- Response teams: role boundaries, communications, training, logistics, medical support, rescue, humanitarian assistance, and after-action learning.

Use simulation levels of detail. Nearby and story-critical entities may run at high fidelity; distant entities may use aggregate models. Never imply every person or object requires a full high-frequency simulation.

## 9. Response-team education
Education is embedded through realistic preparation, decision-making, teamwork, communication, and debriefing. It is not a formal classroom requirement. Scenarios should teach:
- situational awareness and verification;
- role clarity and lawful authority;
- communication and coordination across agencies;
- humanitarian priorities, accessibility, and protection of vulnerable people;
- resource triage and transparent uncertainty;
- documentation, accountability, and after-action improvement.

Training outcomes should be measurable and humane. Do not reward cruelty, unlawful force, or harm to players.

## 10. Law, crime, courts, and prison storylines
Crime and justice may appear as realistic social systems, but must not become caricatures or automatic guilt mechanics. Model investigation, evidence quality, jurisdiction, counsel, hearings, due process, sentencing where legally appropriate, appeals, prison conditions, oversight, rehabilitation, reentry, and the possibility of wrongful outcomes being reviewed. Laws are man-made, jurisdiction-specific, change over time, and must not be represented as universal or infallible.

Characters facing incarceration should retain agency and dignity. Stories may explore confinement, family impact, institutional pressure, reform, lawful appeals, education, work, and reentry. Do not provide real-world instructions for evading custody, defeating security, or committing crimes.

## 11. Film universe and broadcast continuity
Build a story bible and continuity ledger for a long-lived franchise. A century-scale ambition is a creative horizon, not a guarantee that every future film will be produced or that repetition can be mathematically eliminated.

The weekly episode model should store:
- main premiere date/time and audience region;
- exactly one authorized repeat window on a different night;
- episode version, captions/localizations, rights, and delivery verification;
- continuity references and similarity-review results.

Do not schedule or promise a real broadcast until a distributor, rights, production capacity, and audience-market plan are secured. Every installment should add meaningful consequences, perspective, character development, or discovery.

## 12. Missile-crisis / national recovery film concept
A fictional nation-level crisis may begin with a hostile missile launch against the United States. Keep technical launch mechanics, targeting, vulnerabilities, and operational attack detail off-screen or abstract. The dramatic focus is the human and national consequence: warnings, uncertainty, public safety, disrupted services, emergency coordination, rescue, shelter, medical care, displacement, humanitarian aid, recovery, lawful accountability, grief, memory, solidarity, and rebuilding.

The FIVE-MILE GHOST team’s story role is to support protection, recovery, humanitarian coordination, and preventing social systems from collapsing—not to glorify mass harm or provide operational attack instructions. Show losses with dignity, avoid spectacle, and let communities disagree, grieve, cooperate, and continue living. No character or country should be reduced to a stereotype.

## 13. Security and database verification gates
Before a schema or service is accepted:
- threat model and abuse-case review completed;
- least-privilege access matrix reviewed;
- secrets absent from source and logs;
- inputs validated and outputs safely encoded;
- sensitive fields minimized and protected;
- audit events tested for completeness and tamper resistance;
- migration tested on representative data copies;
- backup restored in an isolated environment;
- duplicate, delayed, reordered, and conflicting messages tested;
- retention, deletion, export, and appeal paths verified;
- performance, accessibility, privacy, and failure-mode tests passed;
- source-to-build and source-to-binary provenance recorded.

No "100% secure" claim. Report coverage, results, remaining risks, and evidence.

## 14. Proposed next artifacts
1. Data dictionary with field definitions, nullability, ownership, sensitivity, and retention.
2. Entity-relationship diagram and service-boundary map.
3. Threat model and permission matrix.
4. Migration and recovery runbook.
5. Requirements-to-test traceability matrix.
6. World simulation and event lifecycle acceptance tests.
7. Canon and episode continuity registry.

**Status rule:** Proposed ≠ drafted ≠ implemented ≠ tested ≠ verified ≠ released. Every promotion requires evidence and owner authority.
