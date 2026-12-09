# FIVE-MILE GHOST — Owner Directives and Expansion Register
**Version:** 0.2  
**Status:** Working draft; requirements consolidation, not implementation evidence.  
**Date:** 2026-12-09  
**Authority:** The project owner retains final authority over all project decisions.

## 1. Purpose and governing authority

This register consolidates the project owner's current direction into traceable requirements for the game, living-world simulation, engineering foundation, and film universe. It supplements earlier drafts; it does not replace historical originals or silently approve unresolved creative or technical choices.

The approved Commander photograph and identity are a protected continuity requirement. The Commander must not be replaced before retirement. Only the project owner decides whether and when retirement occurs and what follows.

ChatGPT and GitHub are the designated project collaboration environment. GitHub is the versioned project record. This register is a draft and must not be mistaken for a completed implementation, approved final SMP, production schedule, or release.

## 2. Preservation, rewrite, and integration rules

1. Preserve every authenticated original byte-for-byte before analysis or modification.
2. Keep original, rewrite, recovered fragment, derivative, and test report as distinct record types.
3. Work additively on versioned branches and files. Never destructively overwrite an authenticated historical original.
4. Record source, hash, version, date, provenance, review status, and integration decision for every recovered item.
5. When any authenticated V63/R2 or pre-November 9 material is recovered, preserve and hash it first; compare it with the rewrite; then integrate supported material through a traceable change.
6. Keep unresolved conflicts visible for owner review. A rewrite must never be relabeled as the original.
7. Previously reported V63/R2 test counts remain historical reported results until independently reproduced.

## 3. Supreme Master Plan — expanded mission requirements

FIVE-MILE GHOST is intended to be a realistic, continuously evolving 360-degree living-world experience. Its systems must model meaningful relationships among people, households, communities, institutions, buildings, roads, utilities, animals, plants, trees, wind, weather, water, disasters, response organizations, education, government, laws, justice, business, and recovery.

The world must reflect how people actually live: cooperation and disagreement, work and careers, education, public services, family and community life, hardship, institutional strengths and failures, accountability, and opportunities to rebuild. Represent cultures and populations respectfully; do not reduce nations or peoples to stereotypes.

The experience is entertainment and self-education, not accredited professional or emergency-response training. Teach awareness, empathy, cooperation, and the next right action without encouraging harm toward players. Enforce the established content boundary: no nudity, partial nudity, or X-rated content.

## 4. 360-degree world coverage and continuous review

"360 degrees" is a system-wide acceptance requirement, not merely a camera feature. Review north, south, east, west, above, below, interiors, underground spaces where relevant, boundaries, transitions, and occluded areas.

For each review cycle, inspect:
- Spatial continuity, terrain, collision, visibility, streaming, and world boundaries.
- People, animals, vegetation, buildings, roads, utilities, and environmental interactions.
- Wind, weather, seasons, water, visibility, and disaster consequences.
- Social, economic, government, legal, and community dependencies.
- Accessibility, localization, privacy, security, performance, and save continuity.
- Cross-system events, narrative continuity, and recovery behavior.

Record each check as not reviewed, pass, fail, blocked, or not applicable, with evidence and a defect owner. Do not claim "nothing anywhere is wrong" without defined coverage and recorded tests. Use severity, reproducibility, and risk to prioritize defects.

## 5. Living-world simulation requirements

### 5.1 People and society
Model people as persistent agents with relationships, needs, routines, occupations, skills, education, life events, and changing circumstances. Distinguish simulated fictional people from real player account data. Use bounded, explainable behavior and preserve player privacy.

### 5.2 Buildings and infrastructure
Buildings and infrastructure have purpose, occupants, accessibility, maintenance, utilities, safety conditions, damage states, outages, repair, and lifecycle history. Roads, bridges, communications, hospitals, schools, shelters, and public services must influence one another.

### 5.3 Animals, trees, and ecology
Represent species, habitats, food and water needs, seasons, plant and tree growth, disturbance, and ecological recovery at a level supported by the selected simulation scope. Do not claim every biological process is simulated until implemented and tested.

### 5.4 Wind, weather, and catastrophes
Weather and wind may affect travel, visibility, trees, structures, fire or flood conditions, utilities, animal behavior, and response access. Catastrophes must have a connected lifecycle: conditions, detection, alert, impact, response, humanitarian assistance, restoration of essential services, rebuilding, accountability, and long-term consequences.

### 5.5 Government and laws
Government bodies, laws, regulations, policies, courts, and procedures must be jurisdiction-specific and time-versioned. A law must identify where and when it applies. Research real-world law carefully when a story uses a real jurisdiction; do not invent a universal legal system.

### 5.6 Response-team education
Provide scenario-based learning about communication, coordination, situational awareness, safety, humanitarian needs, first-aid concepts, resource allocation, public information, and recovery. Clearly distinguish game learning from professional certification or real emergency instructions.

## 6. Crime, justice, custody, and future opportunity

Crime and justice stories should show the applicable jurisdiction, investigation and court processes, due process, rights, evidence, appeal, oversight, possible institutional error, accountability, rehabilitation, education, reentry, family reconnection, and future work or business opportunities.

Prison experiences may depict hardship and the struggle to retain dignity and hope. Do not turn prison escape, violence, or evasion into instructional gameplay. Dramatic conflict should emphasize lawful remedies, survival, solidarity, reform, rehabilitation, and building a future after custody.

## 7. Film-universe requirements

### 7.1 Century-scale continuity
Develop a story bible, chronology, character registry, location and jurisdiction registry, canon ledger, rights and provenance records, and a similarity-review archive. Organize stories into distinct eras, generations, communities, and perspectives. Longevity should come from meaningful evolution, not an unsupported promise of zero repetition for 100 years.

Each film or episode must contribute a distinct character choice, consequence, perspective, discovery, relationship, or world change. Revisit themes only when new circumstances give them a different meaning.

### 7.2 Catastrophe, national response, and humanitarian recovery story
One planned fictional film concerns a hostile actor or nation threatening and carrying out a missile attack against the United States. The story follows the consequences for civilians and institutions, the national response, and the FIVE-MILE GHOST team's fictional mission to help address the threat while supporting scattered communities and response efforts.

The dramatic center must include rescue, humanitarian aid, restoring communications and essential services, helping families and communities, lawful accountability, cooperation, grief, memory, and rebuilding. The ending must acknowledge loss without leaving the world frozen in catastrophe: people carry their memories forward and continue living.

Keep operational weapon, targeting, launch, vulnerability, and attack-execution details out of technical exposition. Do not blame an entire nationality or civilian population for the actions of a hostile leadership or actor.

### 7.3 Weekly release ambition
The creative target is one new main episode each week, with one repeat on a different night. This is a future distribution objective, not a booked broadcast commitment. Day, time, broadcaster, platform, licensing, production capacity, and repeat window require a real production and distribution agreement. There is to be only one scheduled repeat of each main episode under this proposed model.

## 8. Database analysis — next engineering deliverables

Extend the existing database draft into:
1. A versioned entity-relationship model.
2. A data dictionary defining each entity, field, key, constraint, owner, provenance, privacy class, and lifecycle.
3. A jurisdiction and effective-date model for laws, policies, and legal cases.
4. An event-sourcing or equivalent history strategy for consequential world changes.
5. A migration registry with reversible or recoverable migration procedures.
6. A canonical identity and asset-provenance model, including the protected Commander source asset.
7. A world-event relationship model connecting people, buildings, environment, government, response, and narrative.
8. Retention, consent, deletion/anonymization, audit, and access-control requirements.
9. Measured performance targets and recovery objectives, selected only after a prototype and workload profile exist.

Candidate storage technologies must be evaluated against actual requirements. Do not select a database or claim global-scale capacity by assumption.

## 9. Auxiliary systems — required cross-system provisions

Expand the auxiliary register into dependency maps, failure modes, permissions, service objectives, and acceptance tests for:
- Identity, authentication, authorization, and consent.
- Save-state, continuity, backup, and disaster recovery.
- Simulation scheduling, time, and deterministic replay.
- Spatial streaming, world coverage, and collision.
- AI character and narrative services with canon and safety boundaries.
- Localization and accessibility.
- Communications, moderation, player safety, and appeals.
- Content rating and prohibited-content enforcement.
- Telemetry, diagnostics, privacy, and redaction.
- Signed content delivery, update, rollback, build, and release.
- Anti-cheat and fair-play controls.
- Community support and operational health monitoring.

Every auxiliary service must fail safely, be independently testable, and remain subordinate to owner-approved project requirements.

## 10. Source, binary, security, and release provisions

Every source change must be versioned, reviewed, and traceable. Every release candidate must identify its exact source commit, build toolchain, dependencies, configuration, target device and ABI, artifact digest, signing identity, test results, known defects, and rollback path.

Never store private signing keys in the repository. Validate untrusted inputs, use least privilege, protect secrets, pin dependencies, review licenses, and test authorization boundaries. A binary is not verified merely because it installs or launches.

Required verification includes functional behavior, integration, database migration, upgrade and rollback, offline and poor-network behavior, performance, accessibility, privacy, security, recovery, and supported-device testing. No production release claim without evidence.

## 11. Merging traffic as an explicit written-code requirement

Traffic is part of the simulation, not decorative animation. The traffic system must model road geometry, lane connections, right-of-way, signals, speed limits, safe following, merging, pedestrians, cyclists, emergency access, incidents, weather, construction, and jurisdiction-specific rules.

Merge behavior must evaluate road design, permitted movements, vehicle speed and spacing, safe gaps, lane-ending conditions, and applicable local law. Do not impose one universal merge rule on every jurisdiction. Visual rendering must reflect authoritative traffic state. Test light, medium, and heavy traffic, congestion, road closures, poor weather, vulnerable road users, emergency vehicles, and repeatable simulation conditions.

## 12. Progress and evidence scorecard

Report progress using evidence-based states:
- **Proposed:** an idea or recommendation exists.
- **Drafted:** a written specification exists.
- **Implemented:** code or data exists in a traceable commit.
- **Tested:** a defined test was executed and results recorded.
- **Verified:** acceptance criteria passed with reproducible evidence.
- **Released:** an approved, signed artifact was distributed.

Measure progress through approved requirements completed, playable capabilities demonstrated, defects resolved, integrations tested, recovery drills passed, security findings remediated, and owner decisions recorded. Do not use invented multipliers or percentages as evidence of progress.

## 13. Immediate next work sequence

1. Preserve and inventory all accessible project files and Git history.
2. Reconcile all owner requirements into a traceable requirements and decision register.
3. Expand the database draft into the entity model and data dictionary.
4. Expand the auxiliary register into dependency and failure-mode maps.
5. Expand the SMP with milestones, acceptance criteria, risk register, and owner decision gates.
6. Select one bounded first playable scenario only after documenting the open choices for owner review.
7. Build and test the smallest end-to-end playable loop before broad implementation.
8. Integrate additional world and franchise systems in measured, reversible increments.
9. Reconcile authenticated recovered originals into the rewrite through provenance-controlled changes.

## 14. Open decisions reserved to the project owner

The following remain open unless and until the project owner decides otherwise:
- First playable region, scenario, role, controls, and mode.
- Initial jurisdiction and the real-world legal sources to model.
- Which environmental and social systems are simulated in the first playable build.
- Initial target concurrency, device scope, hosting, and performance objectives.
- Character, film, episode, and franchise creative approvals.
- Commander retirement and any successor identity.
- Actual broadcast day, time, platform, and distribution arrangement.

**Governing rule: Preserve first. Verify second. Integrate third. Expand carefully. The project owner's authority remains final.**
