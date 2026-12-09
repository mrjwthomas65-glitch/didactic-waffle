# FIVE-MILE GHOST — Source Provenance and Recovery Register
**Status:** Initial register; not evidence that any missing artifact has been recovered.
**Date:** 2026-12-09

## Rules
1. Treat source artifacts as read-only.
2. Record original filename, exact source/location, custodian/origin, acquisition date, byte size, SHA-256, and verification method.
3. Preserve an untouched copy before analysis; conduct work on a separate copy.
4. Never infer that similarly named files are identical.
5. Distinguish: **original verified**, **copy hash-matched**, **candidate/unverified**, **reconstruction**, and **not located**.
6. Record negative searches with scope and date; a failed search is not proof that an artifact never existed.

## Known artifact leads (from prior project records; not independently revalidated in this repository)
| Artifact | Known record | Current recovery status |
|---|---|---|
| V55 Android Studio ZIP | SHA-256: 75c4a5f28ee8113286baec08e83c8b9bfc579a823f54b6f77c835d1900786b8f | Candidate/original not located in this GitHub repository |
| V61 | Described as V55 shell plus V60 HTML candidate; two embedded WebP images reportedly restored using V17 originals | Not located / not revalidated |
| V62 clean master candidate HTML | SHA-256: b070148049ae3810eda31dc68f88054ea440f2c368a38ca783b943503b4a3638; reported size 3,746,532 bytes | Candidate identity known from prior record; source payload not located here |
| V63/R2 | Prior report described 56/56 static checks and 32/32 Chromium checks; original V63 source ZIP missing; candidate folders reportedly empty | Original not recovered; prior test report not independently revalidated |
| Pre-November 9 historical material | User requested recovery of all earlier originals where possible | Search scope and source inventory still required |

## Repository checkpoint
- Repository: https://github.com/mrjwthomas65-glitch/didactic-waffle
- Observed branch: main
- Observed commits: initial README and a draft core-loop document.
- No V55, V61, V62, V63/R2 payload or historical source archive was found in the inspected repository history.
- This is a bounded finding about this repository only, not a claim that the files do not exist elsewhere.

## Required next evidence
For every candidate source, capture the exact source path/account/device/export, original filename, size, timestamp metadata where available, SHA-256, and chain-of-custody notes. Compare hashes before declaring identity. Preserve conflicting candidates separately and document differences.

## Recovery decision labels
- **ORIGINAL VERIFIED:** provenance and identity supported by direct evidence.
- **HASH-MATCHED COPY:** bytes match a separately established original hash.
- **CANDIDATE — UNVERIFIED:** plausible source, identity not yet established.
- **RECONSTRUCTION:** newly assembled or recreated; never call it an original.
- **NOT LOCATED:** not found within the documented search scope.
