# FIVE-MILE GHOST — Auxiliary Systems Register
**Status:** Draft 0.1 — proposed register, not implemented.  
**Authority:** Project owner retains final authority.

## 1. Purpose
Auxiliary systems support the living world. They must serve the mission, remain independently testable, and fail safely without silently corrupting the world or player trust.

## 2. Register

| System | Purpose | Critical dependencies | Required failure behavior | Minimum evidence |
|---|---|---|---|---|
| Identity and access | Authenticate accounts and enforce permissions | Account store, consent, security policy | Deny unsafe access; preserve recovery path | Authentication and authorization tests |
| Save-state and continuity | Preserve player and world progress | Database, versioned schema, backups | Never silently reset; explain recoverable state | Save/restore and migration tests |
| World simulation scheduler | Advance people, weather, wind, wildlife, infrastructure, and events | World state, simulation rules, time service | Pause or degrade bounded subsystems without corrupting state | Deterministic replay and load tests |
| Spatial streaming | Load nearby world content and manage 360-degree coverage | Geography, asset delivery, device memory | Use safe fallbacks; avoid invisible collision or world gaps | Directional, occlusion, boundary, and transition tests |
| AI character and narrative service | Generate dialogue and bounded character behavior | Canon, permissions, moderation, world facts | Fall back to approved dialogue; no autonomous canon edits | Prompt-injection, continuity, and safety tests |
| Localization | Support languages and culturally reviewed text | Content registry, locale metadata | Show approved fallback language clearly | Translation coverage and layout tests |
| Accessibility | Provide readable controls, captions, scalable text, input alternatives | UI, audio, input, profile settings | Retain accessible fallback controls | Assistive and device testing |
| Communications | Support player/team messaging and emergency-style in-world information | Identity, moderation, network | Rate-limit abuse; preserve critical system notices | Abuse, delivery, and outage tests |
| Moderation and player safety | Prevent harassment, exploitation, and abusive content | Reports, policy, audit trail | Restrict harmful behavior while preserving appeals | Scenario-based moderation tests |
| Content rating and boundary enforcement | Enforce no nudity, partial nudity, or X-rated content | Asset pipeline, AI output filters, review | Block publication pending review | Adversarial content tests |
| Telemetry and diagnostics | Measure reliability and player experience | Consent, privacy controls, logging | Minimize collection; do not block play on analytics outage | Privacy and data-loss tests |
| Crash and fault reporting | Diagnose failures | Device logs, consent, redaction | Avoid secrets and unnecessary personal data | Redaction and crash-recovery tests |
| Content delivery | Distribute approved assets and updates | Signed manifests, CDN or equivalent | Verify integrity; rollback invalid update | Signature, integrity, rollback tests |
| Build and release service | Produce traceable installable artifacts | Source control, pinned toolchain, signing | Stop release on failed verification | Reproducible build and signature checks |
| Backup and disaster recovery | Restore source, data, and configuration | Encrypted backups, recovery keys | Alert on failed backup; test restore | Recorded restore drills |
| Anti-cheat and fair play | Protect shared experiences | Server authority, telemetry, appeals | Avoid false-positive permanent penalties | Abuse and appeal tests |
| Community and support | Help players report issues and access assistance | Moderation, knowledge base, privacy | Provide safe escalation and status information | Response-time and resolution metrics |
| Operations dashboard | Show system health and incidents | Telemetry, access control | Read-only safe mode during incident | Permission and alert tests |

## 3. Cross-system operating rules
1. Every system has a named purpose, owner role, security classification, dependency list, and measurable service objective.
2. No auxiliary service may become a hidden authority over canon, Commander identity, or owner-reserved decisions.
3. Consequential actions require bounded permissions, audit records, and approval gates.
4. Systems must define timeouts, retries, idempotency, rate limits, and degraded-mode behavior.
5. Updates must be signed, versioned, reversible where practical, and tested against saved data.
6. AI output must be labeled and reviewed before it changes canonical facts or persistent consequential state.
7. Privacy and accessibility requirements apply across the full system, not only in dedicated modules.

## 4. World simulation dependencies
The living world is a connected system:
- Weather and wind can influence visibility, travel, structures, trees, water, and response conditions.
- Buildings depend on utilities, maintenance, people, roads, and public services.
- Animals and plants depend on habitat, season, climate, water, and human activity.
- Government decisions and laws affect institutions, services, rights, cases, and community outcomes.
- Catastrophes affect people, infrastructure, environment, communications, response capacity, and long-term recovery.
- Education and response-team development affect qualifications, coordination, and future career paths.

These are design relationships, not claims that every interaction is already simulated.

## 5. Monitoring and operational scorecard
Measure:
- Availability and error rates by system.
- Save success, restore success, and migration failures.
- Simulation lag and spatial streaming gaps.
- Accessibility and localization coverage.
- Moderation response and appeal outcomes.
- AI output rejection, correction, and canon-approval rates.
- Security findings, remediation time, and recovery drill results.
- Update signature and rollback success.

Define numeric targets only after a measured prototype establishes realistic baselines.

## 6. Verification status and next step
No auxiliary system listed here is claimed to be implemented. Next, map dependencies for the first playable scenario, select only the essential services, and create testable acceptance criteria. Keep the rest as a documented expansion register.
