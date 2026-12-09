# FIVE-MILE GHOST — Source-Code and Binary Architecture
**Status:** Draft 0.1 — engineering provisions, not implemented or verified.  
**Authority:** Project owner retains final authority.

## 1. Engineering objective
Create software that can be understood, tested, maintained, secured, and rebuilt years later. A binary must be traceable to its source and build process. A successful launch alone is not proof of correctness.

## 2. Repository organization (proposed)
- `/docs` — approved requirements, plans, decisions, architecture, operations.
- `/src` — authored source code, divided into bounded modules.
- `/schemas` — versioned data contracts and migrations.
- `/assets` — licensed or owner-approved source assets and manifests; large or sensitive assets handled under appropriate access controls.
- `/tests` — unit, integration, acceptance, performance, accessibility, security, and recovery tests.
- `/tools` — reproducible build and validation utilities.
- `/config` — non-secret configuration templates.
- `/build-manifests` — source commit, toolchain, dependencies, build settings, and output digests.
- `/release` — release notes and signed artifact references; never commit private signing keys.

## 3. Modularity and contracts
Separate:
- Core domain rules and world-state transitions.
- Database repositories and schema migrations.
- Simulation systems (environment, society, infrastructure, events).
- AI adapters with strict tool and data permissions.
- Player interface, input, accessibility, and localization.
- Networking and synchronization.
- Content and canon validation.
- Security, audit, and moderation.
- Platform-specific build and device integration.

Modules communicate through versioned interfaces. Avoid hidden global state and circular dependencies. Define ownership for every authoritative field.

## 4. Secure source-code provisions
- Validate all untrusted input at boundaries.
- Enforce authorization on the server for shared-world actions.
- Keep secrets out of source, logs, assets, and build artifacts.
- Use least privilege and short-lived scoped credentials where supported.
- Pin dependencies and review licenses and known vulnerabilities.
- Run static analysis, dependency checks, unit tests, and integration tests.
- Protect mainline changes through review and required checks when available.
- Keep development, test, and production credentials separate.
- Record security exceptions, owners, expiry dates, and compensating controls.

## 5. Binary and release provisions
For each release candidate, record:
- Exact source commit and branch/tag.
- Build toolchain and version.
- Dependency lockfiles and software bill of materials.
- Build configuration and target device/ABI.
- Artifact filename, size, and cryptographic digest.
- Signing certificate identity and signature verification result.
- Test suite versions, results, and known defects.
- Database migration compatibility and rollback plan.
- Release approval and publication record.

Never store private signing keys in GitHub. Use a protected signing workflow or a secure offline process with documented custody. A signature proves origin/integrity under its trust assumptions; it does not prove the software is bug-free.

## 6. Verification ladder
1. Source formatting and static checks.
2. Unit tests for domain rules.
3. Schema and migration tests using representative data.
4. Integration tests across database, simulation, AI, and interface boundaries.
5. End-to-end first-scenario acceptance tests.
6. Performance and memory tests on the actual supported device class.
7. Accessibility, localization, privacy, and content-boundary tests.
8. Security review and abuse-case tests.
9. Clean build from a recorded commit.
10. Install, upgrade, rollback, save/restore, and signature verification on target devices.

Record pass, fail, blocked, and not-run separately. Never turn a skipped test into a pass.

## 7. Preservation and change control
- Do not overwrite or delete authenticated historical source.
- Tag or otherwise identify immutable original snapshots.
- Develop rewrites on separate branches or paths with explicit labels.
- Use small commits with descriptive messages.
- Record why each change exists and which requirement it satisfies.
- Require owner review for identity, canon, release, and other reserved decisions.
- Maintain a recovery ledger for missing or disputed artifacts.

## 8. Long-term maintainability
Use documented interfaces, dependency inventories, schema migration histories, architecture decision records, and periodic compatibility reviews. Avoid tying the entire universe to a single engine, vendor, or obsolete platform. Keep exportable source and data formats where practical. Define deprecation and migration policies before removing support.

## 9. Release gate
A release is blocked if any of the following is true:
- Source-to-binary provenance is incomplete.
- Signature or artifact integrity fails.
- A release-blocking security issue remains unresolved.
- Save migration or recovery tests fail.
- Required device, accessibility, privacy, or content tests have not passed.
- Known risks are undocumented.
- Required project-owner approval is absent.

## 10. Current status
This is a proposed engineering standard only. No source tree, build pipeline, signed APK, reproducible binary, security audit, or target-device test is claimed to exist based on this document. Implementation must be evidenced by commits, artifacts, and test reports.
