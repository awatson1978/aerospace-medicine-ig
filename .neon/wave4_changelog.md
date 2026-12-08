# Wave 4 Remediation Change Log — Reference Curation & IG Packaging (v0.7.8)

**Date:** 2026-12-07  
**Reference Audit:** [diagnostic_audit_report.md](diagnostic_audit_report.md)  
**Deferred by User:** `NutritionProducts.fsh` / `Artemis.NutritionProducts.ndjson` / Artemis II Crew Menu table (pending simulator check).

## Verification Summary
- `sushi .`: **0 Errors, 0 Warnings** (733 FHIR resources exported; all 457 grouped artifacts verified)
- `python3 scripts/qc_check.py`: **0 findings** (`pages`, `links`, `fsh`, `ndjson`)

## Changes Made

### 1. Reference Library Curation (`input/pagecontent/references.md`)
- Consolidated **33** fragmented/overlapping sections into **12** coherent domain categories (*Policy, Law & Governance*, *Commercial Spaceflight & Launches*, *Artemis & Lunar Exploration*, *Mars Exploration & Planetary Operations*, *Habitats, Life Support & Spacesuits*, *Astronaut Health & Aerospace Medicine*, *Exercise, Biomechanics & Countermeasures*, *Space Radiation & Biomedical Research*, *Nutrition, Calorie Restriction & Space Agriculture*, *Analog Missions & Crew Training*, *NASA Programs, Data Archives & Standards*, *Historical Missions & Technical Documents*).
- Pruned **15** off-topic, tabloid, clickbait, SEO-blog, raw Google Form, and hotlinked-PNG entries (Cybertruck, Boring Company tunnel, lunar lander video games, Apollo customs, Pope Francis ISS call, SurfAirOS, Wikipedia actuarial lists, `flyfright.com`, `executiveflyers.com`, `breaktimenews.co.uk`, `glassalmanac.com`, `express.co.uk`, `fool.com`, `iflscience.com`, `49197025.hs-sites.com`).
- Deduplicated exact URLs, stripped tracking/referral query parameters (`utm_*`, `referral`, `msclkid`, `emrc`), and normalized all 529 remaining entries to `- ` bullets.

### 2. FSH Hygiene, Typos & Dead File Cleanup
- `input/fsh/RiskAssessment.fsh` — Renamed all 6 misspelled `RiskAssesment*` instances to `RiskAssessment*`, fixed `"explotion"` and `"Calorie Ristrction"` typos, and updated `"Catherine Janeway"` → `"Kathryn Janeway"`.
- `input/fsh/Organization.fsh` — Fixed `UsDeptOfDefence` name (`"ment of Defense"` → `"Department of Defense"`) and removed `"STUB - "` prefix from `SpaceOrg`.
- `input/fsh/Contract.fsh`, `InsurancePlan.fsh`, `Condition.fsh`, `Location.fsh`, `Device.fsh` — Removed leftover SUSHI starter boilerplate comments and `"STUB - "` prefixes from published descriptions; fixed `"outerspace"` → `"outer space"`, `"controled"` → `"controlled"`, and `"Legrange Point 2"` → `"Lagrange Point 2"`.
- `input/fsh/Observation.Kepler.ECI.fsh` — Updated `Observation.Kepler.ECI.1` to instantiate `AstrodynamicsObservation` with a distinct description.
- Removed 2 dead 100%-commented-out JSON files (`input/fsh/Observation.Kepler.ECEF.fsh`, `input/fsh/Observation.Kepler.SEZ.fsh`).

### 3. IG Packaging & Artifacts Organization (`sushi-config.yaml`)
- Aligned `index.md` page title (`Space Health Implementation Guide` → `Aerospace Medicine Implementation Guide`) with the IG `title`.
- Added `contact:` metadata pointing to `https://github.com/awatson1978/aerospace-medicine-ig`.
- Added **11 domain `groups:`** organizing **457** conformance, terminology, ConceptMap, and Questionnaire artifacts on `artifacts.html` (with example instances automatically organized in the standard Examples section).
