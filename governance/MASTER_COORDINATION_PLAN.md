# FIVE-MILE GHOST — Master Coordination Plan
**Status:** Working architecture draft; not a final game specification.
**Date:** 2026-12-09
**Authority:** Project owner retains final approval over design, implementation, releases, and irreversible actions.
**Working boundary:** ChatGPT and GitHub are the designated collaborators. Android-first; preserve future VR and broader platform compatibility. No Dropbox.

## Mission and governing rule
FIVE-MILE GHOST is an evolving living-world experience intended to bring people together through realism, adventure, discovery, personal development, cooperation, and shared experiences.
**EVERYTHING SERVES THE MISSION. NOTHING SUPERSEDES THE MISSION.**

## Three coordinated workstreams

### WS1 — Game and player experience
- Establish the smallest meaningful playable loop using the existing draft as a proposal, not as a final specification.
- Define one bounded first scenario, player role, interaction model, objective, success criteria, and failure handling.
- Keep the experience accessible and understandable on the target Android phone; design interfaces with readable text and simple controls.
- Keep secondary systems out of the critical path unless a documented dependency requires them.
- Gate: owner-reviewed scenario and acceptance checklist, followed by a reproducible playable build and recorded tests.

### WS2 — Continuously living AI environment
- Define world simulation boundaries: time, persistence, inhabitants, ecology/economy/society, events, memory, and causal consequences.
- Model interdependence and realistic complexity without stereotyping peoples or cultures.
- Preserve player safety: no AI-directed harm or destruction toward players; promote awareness, empathy, cooperation, and constructive choices.
- Enforce content boundaries: no nudity or X-rated content; mature themes require honest age/content treatment.
- Separate deterministic world rules from AI-generated dialogue/content; add moderation, provenance, auditability, rollback, and human override.
- Gate: written world-state model, AI authority limits, safety policy, persistence design, and test scenarios before implementation.

### WS3 — Master restoration and recovery
- Inventory all known artifacts, devices, folders, exports, hashes, dates, and custody/origin evidence.
- Recover originals read-only; never overwrite, rename, or silently transform source material.
- Preserve each recovered item byte-for-byte and record its cryptographic hash, source, acquisition date, and verification method.
- Keep originals, working copies, reconstructions, and test outputs in separate clearly labeled locations.
- Gate: original/recovered status requires a matching hash or other documented provenance evidence. A reconstruction must never be labeled an original.

## Cross-workstream architecture
- Maintain one traceable requirements register linking each requirement to its workstream, rationale, dependencies, owner decision, implementation artifact, and test evidence.
- Maintain a decision log and change log. Every proposed change states impact on all three workstreams.
- Use isolated feature branches; protect the baseline branch. No force pushes, destructive cleanup, or replacement of historical artifacts.
- Every deliverable carries status: proposed, drafted, implemented, tested, verified, or owner-approved. These states are not interchangeable.
- Test claims must identify the artifact/version, environment/device, procedure, result, and evidence. No claim of background work or completion without records.

## Current evidence snapshot
- Connected GitHub repository located: mrjwthomas65-glitch/didactic-waffle.
- Default branch observed: main.
- Existing project artifact: foundation/CORE_PLAYABLE_LOOP_DRAFT.md, committed as a draft.
- This coordination plan is being added on an isolated branch; main is not modified.
- No V55/V61/V62/V63/R2 original payloads have been verified in this repository at this checkpoint.
- No playable build, living-world simulation, or restoration has been represented as implemented or tested.

## Immediate parallel objectives
1. WS1: convert the core loop draft's open questions into a decision-ready first-scenario specification and measurable acceptance checklist.
2. WS2: define a minimal persistent world-state schema and AI authority/safety boundary, linked to the first scenario.
3. WS3: create an artifact provenance ledger and pursue original V55/V61/V62/V63/R2 source locations without modifying them.

## Approval and release gates
The project owner's broad approval authorizes investigation, planning, drafting, non-destructive inspection, and isolated-branch work. It does not waive verification, source-preservation, safety, privacy, legal review, or explicit approval for irreversible actions and release decisions.
