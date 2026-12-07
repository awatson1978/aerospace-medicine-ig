# Wave 1 Remediation Change Log (v0.7.2)

**Date:** 2026-12-07  
**Version Bump:** `0.7.0` → `0.7.2` (`sushi-config.yaml`, `CHANGELOG.md`, NDJSON downloads)  
**Reference Audit:** [diagnostic_audit_report.md](diagnostic_audit_report.md)

## Verification Summary
- `sushi .`: **0 Errors, 0 Warnings** (733 FHIR resources exported)
- `python3 scripts/qc_check.py`: **0 findings** (`pages`, `links`, `fsh`, `ndjson`)
- `grep -c '"_id"' input/images/*.ndjson`: **0** across all 27 NDJSON files

## Files Modified

### Configuration & Scripts
- `sushi-config.yaml` — Bumped `version` from `0.7.0` to `0.7.2`.
- `CHANGELOG.md` — Added `0.7.2` release entry.
- `scripts/normalize_ndjson.py` — Added `r.pop('_id', None)` to strip non-FHIR MongoDB `_id` fields on every run.

### FSH Definitions (`input/fsh/`)
- `input/fsh/Questionnaire.fsh` — Fixed `FAA8500Questionnaire` ECG code (`54550000` EEG → `29303009` ECG), `application-type` answer options, and `ame-declaration` `#display` item; removed HERA copy-paste US citizenship & 28–55 age checks from `AstronautFlightReadinessQuestionnaire` (preserved in `HERAAnalogMissionApplication`) and added `certStatus` answer options.
- `input/fsh/GimbalScreening.fsh` — Changed Bundle `type` to `#collection`, relaxed slices to `0..*`, removed `Body height` from `GimbalContraindicatedConditions`, added hypertension & arrhythmia SNOMED codes, and removed SUSHI boilerplate/dead commented draft profiles.
- `input/fsh/questionnaires/*.fsh` — Converted 32 `#display` items with `initial.valueString` to `type = #string` + `readOnly = true` across `MRIDQuestionnaireProfile.fsh` and MRID questionnaires.
- `input/fsh/Nutrition.fsh` — Replaced LOINC `2692-2` (serum protein) with `MacronutrientMetricsCS#protein-grams`; replaced `[oz_av]` with `[foz_us]` in `WaterVolumeUnitsVS`.
- `input/fsh/CardiovascularCountermeasures.fsh` — Reconciled `FDI-Components-001` and `IJV-Flow-During-LBNP-001` from `0.85` to `0.702`.
- `input/fsh/BloodFlowRestriction.fsh` — Updated `BFRT-LowerBody-Session-001` thigh occlusion pressure from `80 mmHg` to `150 mmHg` (~70% LOP).
- `input/fsh/TransfusionMedicine.fsh` — Removed fixed `productCategory = #cells` on `SpaceBloodProduct`.
- `input/fsh/SpaceTelemedicine.fsh` — Fixed `Telemedicine-StoreForward-001` ISS-to-ground latency from `1.3 s` to `0.4 s`.
- `input/fsh/PlanetaryProtection.fsh` — Added `Condition` & `RiskAssessment` to `PlanetaryProtectionCategory` `^context`, clarified R4 `Group` subject guidance, updated DHMR cycle to `112°C / 30 hr` (`>4-log`) and post-sterilization swab date to `2028-01-11`.
- `input/fsh/Biomanufacturing.fsh` — Changed `energyInput` unit from `#kW` to `#kW.h`; reconciled 50 L algae PBR O₂ output (`0.04 kg/d`, `1.8 kWh`) with 14-day harvest mass balance.
- `input/fsh/EVASystemsExpansion.fsh` — Updated `ArtemisIV-SuitProvisioning-001` to reference `Device/xEVASSpacesuit` and `"Artemis IV HLS"`.
- `input/fsh/EnvironmentalMonitoring.fsh` — Replaced fabricated `http://loinc.org#environmental` with `AerospaceObservationCategoryCS#environmental`; relaxed `EnvironmentalMonitoringLogicalModel` BackboneElements from `1..1` to `0..1`.
- `input/fsh/LifeSupportTelemetry.fsh` — Fixed CO₂ limit averaging window (`1-hr` → `24-hr average`).
- `input/fsh/MarsDirectProfiles.fsh` — Replaced `ucum-bodyweight` binding on `ISRUProductionLog` with fixed `#kg`.
- `input/fsh/CrewedMarsMissions.fsh` — Updated SpaceX Starship `surfaceStayDays` from `180` to `500`.

### Narrative Pages (`input/pagecontent/`)
- `eclss.md` — Removed LLM prompt leak (`L135`), fixed `0.3–0.5% CO₂` (`3,000–5,000 ppm`), fixed `~4000 ppm/hr` → `~4,000 ppm 24-hr average`.
- `missions-artemis.md` — Fixed GCR dose rate (`2–3 orders of magnitude` → `roughly 2–4 times higher than LEO`).
- `missions-marsdirect.md` — Fixed DRA 5.0 (`LEO assembly`), Starship stay (`~18-month / ~500-sol`), and percent-encoded URL parentheses.
- `crew-rescue.md` — Fixed lunar (`~1.3 s`) and Mars (`3–22 min`) latency.
- `space-telemedicine.md` — Corrected Mars relay constellation latency vs. bandwidth/coverage framing.
- `radiation-tracking.md` — Fixed organ-vs-effective-dose physics note and HERA acronym (*Hybrid Electronic Radiation Assessor*).
- `mentalhealth.md` — Fixed Example 2 (`CumulativeStressBurden`) `"stress units"` → `"score"` and cleaned dirty reference URLs.
- `nutrition.md` — Replaced LOINC `2692-2` in Example 1 with `MacronutrientMetricsCS#protein-grams` and percent-encoded URL parentheses.
- `blood-flow-restriction.md` — Added vascular/DVT screening guidance and tempered bone-loading phrasing.
- `planetary-protection.md` — Corrected `NPD 8020.12D` → `NPR 8020.12D` / `NPD 8020.7` / `NASA-STD-8719.27`.
- `screening-analog.md` — Fixed Star Harbor → NASTAR Center attribution for centrifuge age range `22 to 88`.
- `screening-astronaut.md` — Updated astronaut height range, added `mmHg`, and distinguished Inspiration4 vs. Axiom/ISS clearance.
- `screening-gimbal.md` — Updated `GimbalScreening` Bundle description from `document` to `collection`.
- `scuba-training.md` — Clarified AMADEE as a desert surface analog complementing underwater VR programs like MOONDIVE.
- `downloads.md` — Fixed `{::download="true"}` → `{:download="true"}` and grammar typos.
- `references.md` — Fixed unescaped URL parentheses, nested link brackets, cookie-error redirect URL, and `www-acc.esa.int`.

### NDJSON Downloads (`input/images/*.ndjson`)
- Stripped MongoDB `_id` fields from all 7 `SpaceHealth.*.ndjson` files and regenerated/re-stamped all NDJSON downloads for `0.7.2`.
