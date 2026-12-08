# Wave 3 Remediation Change Log — Editorial & Natural English Polish (v0.7.6)

**Date:** 2026-12-07  
**Reference Audit:** [diagnostic_audit_report.md](diagnostic_audit_report.md)  
**Scope:** Narrative Markdown only (no FSH schema changes; Artemis II Crew Menu table left untouched per user request).

## Verification Summary
- `python3 scripts/qc_check.py`: **0 findings** (`pages`, `links`, `fsh`, `ndjson`)

## Changes Made

### 1. Tone & Natural English Tightening (6 Core Pages)
- `input/pagecontent/radiation-tracking.md` — Replaced 10 dramatic/magazine-style section openers (`"Behind every..."`, `"tells a story"`, `"Imagine leaving..."`, etc.) with concise technical IG prose; removed non-applicable `21 CFR Part 1040` FDA laser/X-ray citation.
- `input/pagecontent/mentalhealth.md` — Tightened dramatic overview and physiologic intro, removed inaccurate ISS multi-second latency vignette, updated Mars latency to `3–22 minutes`, and qualified the third-quarter phenomenon as having mixed empirical evidence.
- `input/pagecontent/fitness.md` — Replaced Olympic-athlete hyperbole, framed the E4D / treadmill-replacement study groups (`NTRS 20240000929`), corrected LeBlanc et al. (1995) short-duration muscle loss (`~5–8%`), clarified harness loading (`70–80%` BW), fixed `O-Link` → `Olink`, defined `L-`/`FD`/`R+` timepoints, and removed 4 duplicate/pop-press references.
- `input/pagecontent/nutrition.md` — Removed template-cloned meta-references to radiation tracking, tempered Biosphere 2 / intentional caloric deficit framing, clarified in-flight caloric estimation uncertainty, and converted the raw `<https://...>` Artemis II infographic URL to a proper markdown link (Artemis II menu table untouched).
- `input/pagecontent/missions-artemis.md` — Replaced theatrical launch/closing essay prose, replaced `rad` with `mSv`, refined `ArtemisCertifiedDevicesCS` description (`Program-baseline and flight-qualified`), and stripped SpaceNews UTM tracking parameters.
- `input/pagecontent/missions-marsdirect.md` — Tightened opening/closing essay prose, unified `Project Athena / Olympus (2025)` naming, standardized metric tonnes (`t`), and consolidated 3 repeated `"illustrative scenario"` disclaimers into one intro note.

### 2. Scope, Clinical Clarity & Reference Formatting
- `input/pagecontent/eclss.md` — Fixed `air_filter_status` formatting, `"an OK filter"`, `microsieverts`, `"starts at mission start"`, `Airborne` typo, removed duplicate Airborne Particulate Monitor link, and stripped `?emrc=` query params.
- `input/pagecontent/biomes.md` — Explicitly distinguished Earth-based atmospheric dome differential pressure (`pressure_diff_pa` near zero with external expansion lung) from pressurized spacecraft/lunar/Martian habitats (`56.5–101.3 kPa` against vacuum).
- `input/pagecontent/metabolic-hibernation.md` — Clarified IV dexmedetomidine as a loading bolus, named dexmedetomidine in the 5-day Flickinger et al. (2025) protocol, and explained the `2 µg/kg` vs. `4.0 µg/kg` oral loading dose difference.
- `input/pagecontent/hyperbaric-medicine.md` — Corrected `"bone stress"` → `"skeletal unloading"`, converted all 4 bare reference URLs to markdown links, and pointed `[4]` to the FHIR R4 canonical URL instead of `build.fhir.org`.

### 3. Site-Wide Editorial Hygiene
- **Removed inconsistent Jekyll YAML frontmatter** from all 8 pages that carried it (`biomanufacturing.md`, `blood-flow-restriction.md`, `crew-rescue.md`, `downloads.md`, `eva-systems.md`, `planetary-protection.md`, `space-omics.md`, `space-telemedicine.md`) so all 31 pages rely uniformly on `sushi-config.yaml`.
- **Standardized American English** across `pagecontent/`: `metres` → `meters` (`scuba-training.md`), `penalising` → `penalizing` (`cardiovascular-countermeasures.md`), `colour` → `color` (`screening-astronaut.md`), `modelled` → `modeled` (`missions-artemis.md`), `manoeuvres` → `maneuvers` (`screening-gimbal.md`).
- `input/pagecontent/index.md` — Fixed `"lunar occupations"` → `"lunar habitation"`, hyphen/em-dash punctuation, and unmatched em-dash in the TrialX/EXPAND acknowledgement.
- `input/pagecontent/space-agriculture.md` — Fixed `"greater relative abundance"` → `"greater bacterial richness/diversity"`, distinguished bacterial families (`Erwiniaceae`, `Rhizobiaceae`) from genera, and italicized all bacterial and fungal genus names.
- `input/pagecontent/space-telemedicine.md` — Removed 2 stray SOMA references carried over from `space-omics.md`.
