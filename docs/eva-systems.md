# EVA Systems - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* **EVA Systems**

## EVA Systems

### Overview

Extravehicular Activity (EVA) systems are among the most complex and mission-critical elements of human spaceflight. The NASA Exploration Extravehicular Activity Services (xEVAS) program is procuring the next-generation spacesuits for Artemis lunar surface operations and future Mars missions from commercial providers. These suits must support extended EVAs, provide redundancy for crew safety, and integrate with lunar habitats and rovers.

This page defines FHIR profiles for xEVAS suit definitions, provisioning records, and redundancy assessments. It is a first pass at the domain: the profiles cover what a mission planner needs to know about which suits are where and whether enough of them work, not yet the physiological telemetry streamed from a suit during an EVA.

**Current Scope**

* Exploration Extravehicular Mobility Unit (xEMU) and commercial partners (e.g., the Axiom AxEMU)
* Suit provisioning logistics for multi-EVA campaigns
* Redundancy tracking for consumables, maintenance, and spare components

### FHIR Profiles and Extensions

#### Recommended Resources

* `Device` / `DeviceDefinition` – spacesuit hardware and model specifications
* `SupplyDelivery` – provisioning and logistics
* `Observation` / `RiskAssessment` – redundancy, status, and DCS risk tracking
* `Procedure` – EVA operations and maintenance

#### Core Profiles

* **[xEVAS Suit Definition](StructureDefinition-xevas-suit-definition.md)** – Standardized `DeviceDefinition` for a spacesuit model capturing model name, manufacturer, physical/operational properties (such as maximum operating pressure and EVA duration), and gravity context. Individual suit `Device` instances can record their current configuration via the [Suit Operational State](StructureDefinition-suit-operational-state.md) extension.
* **[EVA Suit Provisioning Record](StructureDefinition-eva-suit-provisioning-record.md)** – `SupplyDelivery` profile tracking suit provisioning status, supplied suit quantity/device reference, occurrence date, and destination.
* **[Suit Redundancy Assessment](StructureDefinition-suit-redundancy-assessment.md)** – `Observation` profile capturing primary suit status, backup suit status, aggregate consumables remaining (hours), and next maintenance due date.

#### Related EVA Clinical & Operational Profiles

* **[DCS Risk Assessment](StructureDefinition-dcs-risk-assessment.md)** – Individualized EVA decompression sickness susceptibility assessment
* **[EVA Procedure](StructureDefinition-eva-procedure.md)** and **[Mars EVA Procedure](StructureDefinition-mars-eva-procedure.md)** – Lunar and Martian extravehicular activity procedure profiles

#### Proposed Profiles (not yet defined)

* `EVASuitTelemetryBundle` – Real-time or post-EVA suit performance data
* `EVAMaintenanceProcedure` – Scheduled and unscheduled maintenance actions

### Examples

* [xEVAS Lunar Suit Definition](DeviceDefinition-xEVAS-LunarSuit-Def-001.md) – a suit model configured for planetary-surface EVA
* [Artemis IV Suit Provisioning](SupplyDelivery-ArtemisIV-SuitProvisioning-001.md) – suits pre-positioned for the first crewed south-pole landing
* [ISS Suit Redundancy Assessment](Observation-SuitRedundancy-Assessment-001.md) – primary and backup suit status with consumables remaining

### Standardized Terminologies

* [EVA Suit State Code System](CodeSystem-eva-suit-state-cs.md) and [Value Set](ValueSet-eva-suit-state-vs.md) – microgravity-config, planetary-surface-config, iva-rescue-config, pressurization-test, stowed
* [Suit Provisioning Status Code System](CodeSystem-suit-provisioning-status-cs.md) and [Value Set](ValueSet-suit-provisioning-status-vs.md) – pre-positioned, in-transit, deployed-primary, deployed-backup, maintenance-required, end-of-life
* [EVA Suit Inventory Metric Code System](CodeSystem-eva-suit-inventory-metric-cs.md) – primary-suit-status, backup-suit-status, consumables-remaining, next-maintenance-due

#### Proposed Terminology (not yet defined)

* `XEVASSuitModelCS` – suit models (xemu, axemu, commercial-variant); the example instances currently carry the model in `DeviceDefinition.deviceName`
* `EVAConsumableTypeVS` – consumable classes (oxygen, battery, cooling-water, co2-scrubber, lithium-hydroxide)
* `SuitRedundancyStatusVS` – overall redundancy verdict (fully-redundant, marginal, critical-shortfall)

### Architectural Alignment

This content integrates with:

* [Artemis](missions-artemis.md) and [Mars Direct](missions-marsdirect.md) (lunar and Mars EVA operations)
* [Hyperbaric Medicine](hyperbaric-medicine.md) and [SCUBA Training](scuba-training.md) (EVA prebreathe, DCS risk, and neutral buoyancy training)
* [NASA Medical Requirements](nasa-medical-requirements.md) (`MEDB 6.1` EVA Medical Requirements and `MR087S` Prebreathe Protocol)
* [Space Telemedicine](space-telemedicine.md) (real-time suit telemetry consults)
* [Crew Evacuation and Emergency Response](crew-rescue.md) (EVA abort scenarios)
* [Planetary Protection](planetary-protection.md) (suit decontamination)
* [ECLSS](eclss.md) (suit life-support interface)

### References

* National Aeronautics and Space Administration. **NASA Exploration Spacesuits (xEVAS).** [https://www.nasa.gov/humans-in-space/astronauts/nasa-exploration-spacesuits/](https://www.nasa.gov/humans-in-space/astronauts/nasa-exploration-spacesuits/)
* National Aeronautics and Space Administration Office of Inspector General. **NASA's Acquisition of Next-Generation Spacesuit Services.** 2026. [https://oig.nasa.gov/audits/nasas-acquisition-of-next-generation-spacesuit-services/](https://oig.nasa.gov/audits/nasas-acquisition-of-next-generation-spacesuit-services/)
* Harwood E. **Prioritization Strategies for Adapting EVA Spacesuit Architectures: Moon to Mars.** Master's thesis, Massachusetts Institute of Technology, 2026. [https://bpb-us-e1.wpmucdn.com/sites.mit.edu/dist/e/1448/files/2026/05/harwood26a.pdf](https://bpb-us-e1.wpmucdn.com/sites.mit.edu/dist/e/1448/files/2026/05/harwood26a.pdf)
* National Aeronautics and Space Administration. **EVA Reference Documents.** NASA Johnson Space Center. [https://www.nasa.gov/humans-in-space/extravehicular-activity-reference-documents/](https://www.nasa.gov/humans-in-space/extravehicular-activity-reference-documents/)
* National Aeronautics and Space Administration Office of Inspector General. **NASA's Management of ISS Extravehicular Activity Spacesuits.** [https://oig.nasa.gov/office-of-inspector-general-oig/audit-reports/nasas-management-of-iss-extravehicular-activity-spacesuits/](https://oig.nasa.gov/office-of-inspector-general-oig/audit-reports/nasas-management-of-iss-extravehicular-activity-spacesuits/)
* National Aeronautics and Space Administration. **Human Integration Design Handbook (HIDH).** NASA/SP-2010-3407. [https://www.nasa.gov/human-integration-design-handbook/](https://www.nasa.gov/human-integration-design-handbook/)
* Axiom Space. **Axiom Space spacesuits (AxEMU).** [https://www.axiomspace.com/news/axiom-space-spacesuits](https://www.axiomspace.com/news/axiom-space-spacesuits)
* ILC Dover. **Spacesuits.** [https://ilcdoverastrospace.com/aerospace/spacesuits/](https://ilcdoverastrospace.com/aerospace/spacesuits/)
* American Scientist. "The Past and Future Space Suit." [https://www.americanscientist.org/article/the-past-and-future-space-suit](https://www.americanscientist.org/article/the-past-and-future-space-suit)
* Aerospace America. "Tomorrow's Spacesuits." [https://aerospaceamerica.aiaa.org/features/tomorrows-spacesuits/](https://aerospaceamerica.aiaa.org/features/tomorrows-spacesuits/)
* Spectrum News 13. "From Apollo to Artemis: How Axiom Space's New Suits Will Handle the Harsh Moon Dust." July 17, 2023. [https://mynews13.com/fl/orlando/space/2023/07/17/from-apollo-to-artemis-how-axiom-space-s-new-suits-will-handle-the-harsh-moon-dust](https://mynews13.com/fl/orlando/space/2023/07/17/from-apollo-to-artemis-how-axiom-space-s-new-suits-will-handle-the-harsh-moon-dust)
* Futurism. "Problem: SpaceX & Boeing Suits Not Compatible for Rescue." [https://futurism.com/stranded-astronauts-spacex-boeing-spacesuits-incompatible](https://futurism.com/stranded-astronauts-spacex-boeing-spacesuits-incompatible)
* National Aeronautics and Space Administration. "Eye Checks, Pain Studies, and Spacesuit Checks Wrap Up Workweek." **ISS Blog**, January 10, 2020. [https://blogs.nasa.gov/spacestation/2020/01/10/eye-checks-pain-studies-and-spacesuit-checks-wrap-up-workweek/](https://blogs.nasa.gov/spacestation/2020/01/10/eye-checks-pain-studies-and-spacesuit-checks-wrap-up-workweek/)
* Remcom. "Wireless Modeling for Artemis Lunar Spacesuits and Vehicles." **Military Aerospace Electronics**, 2025. [https://www.militaryaerospace.com/communications/news/55319584/remcom-develops-wireless-modeling-for-artemis-lunar-spacesuits-and-vehicles](https://www.militaryaerospace.com/communications/news/55319584/remcom-develops-wireless-modeling-for-artemis-lunar-spacesuits-and-vehicles)

