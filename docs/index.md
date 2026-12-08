# Aerospace Medicine Implementation Guide - Aerospace Medicine Implementation Guide v0.8.1

* [**Table of Contents**](toc.md)
* **Aerospace Medicine Implementation Guide**

## Aerospace Medicine Implementation Guide

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/ImplementationGuide/mitre.fhir.spacehealth | *Version*:0.8.1 |
| Draft as of 2026-12-07 | *Computable Name*:AerospaceMedicineIG |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

### Overview

Welcome to the FHIR Implementation Guide for Aerospace Medicine (MITRE). This guide documents a standardized approach for modeling and exchanging health and medical data in aerospace environments using the Fast Healthcare Interoperability Resources (FHIR) specification. The goal of this IG is to bridge the gap between terrestrial healthcare informatics and the emerging needs of space medicine by enabling consistent, interoperable simulation and data exchange across mission profiles, devices, and care environments.

This guide is intended for developers, researchers, mission planners, medical device manufacturers, and clinicians who are designing, evaluating, or simulating health monitoring systems in aerospace domains—from commercial space tourism to long-duration crewed missions. It provides the data schemas, usage patterns, and practical mappings needed to support synthetic patient generation and interoperability across the continuum of spaceflight health data—from pre-launch screening to in-flight telemetry to post-mission rehabilitation.

![](./AstronauticalHealthRecordEcosystem.jpg)

The design philosophy of this guide is grounded in a central thesis:

> A hospital ICU bed, an astronaut's spacesuit, and NASA mission control all share a common imperative: to continuously monitor, analyze, and act upon a human's vital signs in a life-critical environment.

If this thesis holds, then the boundaries between Earth-based clinical care and spaceflight operational medicine begin to blur. The underlying data requirements of intensive care units—real-time biometric streaming, automated alerting, device interoperability, and physician oversight—are strikingly similar to those required for safeguarding astronauts in microgravity or hostile environments. Conversely, the rugged, autonomous, and adaptive systems developed for human spaceflight offer a promising model for remote, resource-constrained, and austere healthcare delivery on Earth.

This dual-use insight informs the architecture of this implementation guide. It proposes that spacesuits, spacecraft life support systems, and mission control centers should function as distributed, mobile intensive care environments. To enable this, they must speak the same language as Earth-based healthcare systems—namely, the FHIR standard that underpins modern electronic health record (EHR) systems, clinical decision support tools, and remote patient monitoring platforms.

By modeling aerospace medicine scenarios using FHIR resources, we unlock a number of benefits:

* We align space medicine data with terrestrial clinical systems, allowing seamless integration with hospital EMRs, biosurveillance platforms, and public health registries.
* We enable robust simulation of mission-specific medical events using synthetic patients, supporting validation, training, and protocol development without exposing real-world health data.
* We promote interoperability across vendors and systems—from wearable sensors in suits, to rovers and habitats, to ground-based mission support teams—by anchoring them to a shared, standards-based data model.

This guide includes scenario-specific implementations of FHIR resources such as Observation, Encounter, Procedure, Condition, Device, and MedicationAdministration, with extensions and constraints suitable for the aerospace domain. Use cases include:

* Health assessments before and after reentry
* Flight readiness evaluations and crew medical certification
* Continuous physiologic monitoring in microgravity
* Radiation exposure tracking during lunar EVAs
* Emergency response modeling in pressurized rovers or habitats
* Actuarial analysis of risk factors for the insurance industry.

Ultimately, this implementation guide is not only a tool for simulating patients in space — it bridges aerospace and clinical medicine to support next-generation health systems for both Earth and space. As commercial spaceflight, lunar habitation, and human Mars missions expand, this infrastructure provides a shared foundation for safety, interoperability, and resilience.

### Use-Case Scenarios

The profiles and examples in this guide were organized around a set of mission scenarios, each with a stated health objective. They range from terrestrial analogs that already generate FHIR data today to lunar surface operations that do not yet exist.

* **Space vehicle launch** – mission risk and flight insurance calculations; modeling of catastrophic failure modes.
* **ICU monitoring** – remote patient monitoring of an intensive-care patient; vital sign monitoring in a telehealth environment.
* **Wearables monitoring** – smart clothing, fitness trackers, and other devices in a body area network; vital sign baselining and monitoring.
* **Medical home reported outcomes** – remote patient monitoring and patient-reported outcomes in a medical home; vital sign and environmental monitoring.
* **Space tourism** – commercial suborbital or orbital flight of less than one day past the Kármán line; integration of passenger hospital records.
* **Space occupational safety** – occupational health considerations for astronauts; osteoporosis and ocular degeneration management.
* **Space walk** – occupational safety for extravehicular activity; vital sign monitoring in a microgravity environment.
* **Artemis surface camp** – extended stay on the lunar surface; inflatable habitat with a contained atmosphere.
* **Lunar prospecting** – surveying and prospecting for ice mining and lunar cave habitats; radiation exposure management.
* **Lunar radio telescope installation** – construction of a crater-based radio telescope; resource maintenance and multi-person surface missions.
* **Lunar Gateway** – transfer operations through the Gateway station; airlocks and closed-loop environment transfers.
* **Lunar ice mining** – mining in a permanently shadowed crater; occupational safety while operating heavy equipment in reduced gravity.
* **Lunar biodome construction** – habitat construction; environmental monitoring, including micrometeorites and solar storms.
* **Lunar farming** – food production on the lunar surface; calorie production and food safety.

### Provenance and Example Data

Every example instance in this guide carries a `meta.source` that says where its data came from, so that a consuming system can tell test data from reference data. Synthetic subjects use `https://awatson1978.github.io/aerospace-medicine-ig/provenance/synthetic`; fictional characters (the Star Trek-named crew used to make the examples memorable) use `/provenance/fictional`; real facilities, agencies, and missions taken from public documents use `/provenance/public-record`; and instances transcribed from an external document carry that document's URL (the NASA Medical Requirements Integration Document questionnaires, for example, cite the NASA Life Sciences Portal library). Synthetic and fictional resources additionally carry the `HTEST` tag from `http://terminology.hl7.org/CodeSystem/v3-ActReason`, which marks them as test health data that must never be treated as a real patient record. [Kathryn Janeway](Patient-janeway.md) is an example of a fictional patient, and [ExampleAstronaut](Patient-ExampleAstronaut.md) is the primary synthetic subject used across the guide's clinical examples (supplemented by [MarsCrewMember1](Patient-MarsCrewMember1.md) and [MarsCrewMember2](Patient-MarsCrewMember2.md) in the Mars Direct scenarios).

### Roadmap

The following topics are planned for future expansion beyond the current pages and profile sets in this guide:

* Medical imaging (DICOM / orbital ultrasound workflows)
* Sensor calibration and drift tracking
* Lunar time, clock synchronization and relativistic timekeeping (Mars time is covered on the [Timekeeping](timekeeping.md) page)
* Fungal microbiome surveillance
* Closed-loop waste and water recycling telemetry
* Lunar base and pressurized rover operations
* Commercial spaceflight mission profiles (beyond current NDJSON registries)
* X-ray and radiographic evaluation

### Publication Notice and Acknowledgements

#### Publication and Release Notice

This Implementation Guide was originated and developed by the author during the course of independent research and professional inquiry conducted while working within U.S. Federal laboratory environments, including the Centers for Medicare & Medicaid Services (CMS) Alliance for Modernized Healthcare (AMH), the Center for Advanced Aviation System Development (CAASD), and the FAA Office of Aerospace Medicine.

The work reflects the author's independent technical analysis, research interests, and subject-matter expertise in aerospace medicine, space health systems, and clinical interoperability, and was developed outside the scope of any specific sponsored program, contract, or commissioned deliverable.

This document was reviewed and approved for public release under established institutional public-release procedures.

Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.

Copyright 2022-2026 The MITRE Corporation and Abigail Watson. This Implementation Guide is licensed under the [Creative Commons Attribution-NoDerivatives 4.0 International License (CC BY-ND 4.0)](https://creativecommons.org/licenses/by-nd/4.0/): it may be shared and implemented with attribution, but modified versions may not be redistributed.

#### Acknowledgements

The author acknowledges valuable discussions, domain insights, and informal technical feedback from collaborators and stakeholders across the aerospace medicine, clinical research, and space health communities. General domain awareness, conceptual framing, and use-case exploration reflected in this Implementation Guide have benefited from professional interactions with teams from Space ISAC and other NASA-affiliated researchers.

The [TrialX](https://trialx.com/) team has provided collaborative feedback and is among the first organizations to implement content from this IG. Their work on the **HERMES** health data management platform, funded by the **Translational Research Institute for Space Health (TRISH)** in collaboration with the **EXPAND** program, includes an ongoing effort to adopt FHIR-based interoperability standards in the HERMES platform. This independent adoption reflects a broader movement toward open, standards-based health data systems in human spaceflight.

This Implementation Guide builds on a tradition of federally funded research and development in aerospace systems. MITRE's involvement in aerospace dates to the Apollo program and continues through its management of the CMS Alliance for Modernized Healthcare (AMH) and the Center for Advanced Aviation System Development (CAASD), where foundational work on clinical interoperability and aviation safety standards informs this guide's approach.

The views, specifications, and implementation guidance expressed in this document are solely those of the author and do not necessarily reflect the official views, policies, or endorsement of any organization referenced herein.

#### Use of Large Language Models

Significant portions of this Implementation Guide were developed with the assistance of Large Language Models (LLMs), used as research and development tools under the direct supervision and editorial control of the author. The author takes full responsibility for the accuracy, appropriateness, and scientific rigor of all content presented herein.

**Tools Used:**

* **ChatGPT Deep Research** (OpenAI) — Supplemental research for source validation, cross-referencing, and domain exploration
* **Claude Code** (Anthropic) — Primary assistant for FHIR resource development, CodeSystem generation, mission architecture research, and technical documentation

**LLM-Assisted Activities:**

* Literature review and reference discovery (aerospace medicine, space health, mission architectures)
* Summarization of key stakeholders, equipment, locations, studies, procedures, conditions, etc.
* Medical terminology mapping to standardized vocabularies (SNOMED CT, LOINC, RxNorm, ICD-10)
* FHIR resource modeling and profile development
* CodeSystem and ValueSet creation for aerospace-specific terminologies
* Generation of synthetic data files (NDJSON patient records, organization catalogs, device inventories)
* Technical writing support for use cases, implementation guidance, and mission scenarios
* Quality control through multi-LLM cross-checking and validation

**Methodology:** Multiple LLMs were used in an iterative, cross-checking approach to enhance accuracy and reduce hallucination risk. When LLMs generated content (including mission descriptions, device specifications, crew rosters, or landing site coordinates), outputs were systematically validated against authoritative sources (NASA documentation, peer-reviewed literature, official mission briefings, and published standards). The author exercised editorial judgment at every stage, including prompt engineering, output evaluation, fact-checking, FHIR data validation, and final approval.

**Human Oversight:** All clinical reasoning, medical safety considerations, FHIR conformance decisions, and implementation recommendations were reviewed and approved by the author. LLMs served as assistive tools to accelerate research, automate repetitive tasks (such as JSON file generation), and synthesize large volumes of source material — but did not autonomously author clinical guidance or make binding technical decisions.

**Transparency and Limitations:** While LLMs significantly enhanced the efficiency and scope of this work, they are imperfect tools subject to errors, outdated training data, and occasional factual inaccuracies. Users of this Implementation Guide should independently verify mission-critical information, especially where human safety, regulatory compliance, or clinical decision-making is concerned. The author welcomes feedback and corrections to improve the accuracy and utility of this guide.



## Resource Content

```json
{
  "resourceType" : "ImplementationGuide",
  "id" : "mitre.fhir.spacehealth",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/ImplementationGuide/mitre.fhir.spacehealth",
  "version" : "0.8.1",
  "name" : "AerospaceMedicineIG",
  "title" : "Aerospace Medicine Implementation Guide",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-12-07T22:15:53-07:00",
  "publisher" : "MITRE",
  "contact" : [
    {
      "name" : "MITRE",
      "telecom" : [
        {
          "system" : "url",
          "value" : "https://www.mitre.org/"
        }
      ]
    },
    {
      "name" : "Aerospace Medicine IG Maintainers",
      "telecom" : [
        {
          "system" : "url",
          "value" : "https://github.com/awatson1978/aerospace-medicine-ig"
        }
      ]
    }
  ],
  "description" : "FHIR R4 profiles, terminology, questionnaires and examples for aerospace medicine, covering astronaut health monitoring, flight-readiness screening, NASA medical requirements, mission and device registries, and environmental health telemetry for spaceflight and analog missions.",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "packageId" : "mitre.fhir.spacehealth",
  "license" : "CC-BY-ND-4.0",
  "fhirVersion" : ["4.0.1"],
  "dependsOn" : [
    {
      "id" : "hl7tx",
      "extension" : [
        {
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
          "valueMarkdown" : "Automatically added as a dependency - all IGs depend on HL7 Terminology"
        }
      ],
      "uri" : "http://terminology.hl7.org/ImplementationGuide/hl7.terminology",
      "packageId" : "hl7.terminology.r4",
      "version" : "7.5.0"
    },
    {
      "id" : "hl7ext",
      "extension" : [
        {
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
          "valueMarkdown" : "Automatically added as a dependency - all IGs depend on the HL7 Extension Pack"
        }
      ],
      "uri" : "http://hl7.org/fhir/extensions/ImplementationGuide/hl7.fhir.uv.extensions",
      "packageId" : "hl7.fhir.uv.extensions.r4",
      "version" : "5.4.1"
    },
    {
      "id" : "hl7_fhir_us_core",
      "uri" : "http://hl7.org/fhir/us/core/ImplementationGuide/hl7.fhir.us.core",
      "packageId" : "hl7.fhir.us.core",
      "version" : "4.0.0"
    },
    {
      "id" : "hl7_fhir_uv_sdc",
      "uri" : "http://hl7.org/fhir/uv/sdc/ImplementationGuide/hl7.fhir.uv.sdc",
      "packageId" : "hl7.fhir.uv.sdc",
      "version" : "3.0.0"
    }
  ],
  "definition" : {
    "extension" : [
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "copyrightyear"
          },
          {
            "url" : "value",
            "valueString" : "2022+"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "releaselabel"
          },
          {
            "url" : "value",
            "valueString" : "ci-build"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "autoload-resources"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "path-liquid"
          },
          {
            "url" : "value",
            "valueString" : "template/liquid"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "path-liquid"
          },
          {
            "url" : "value",
            "valueString" : "input/liquid"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "path-qa"
          },
          {
            "url" : "value",
            "valueString" : "temp/qa"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "path-temp"
          },
          {
            "url" : "value",
            "valueString" : "temp/pages"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "path-output"
          },
          {
            "url" : "value",
            "valueString" : "output"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "path-suppressed-warnings"
          },
          {
            "url" : "value",
            "valueString" : "input/ignoreWarnings.txt"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "path-history"
          },
          {
            "url" : "value",
            "valueString" : "https://awatson1978.github.io/aerospace-medicine-ig/history.html"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "template-html"
          },
          {
            "url" : "value",
            "valueString" : "template-page.html"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "template-md"
          },
          {
            "url" : "value",
            "valueString" : "template-page-md.html"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "apply-contact"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "apply-context"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "apply-copyright"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "apply-jurisdiction"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "apply-license"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "apply-publisher"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "apply-version"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "apply-wg"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "active-tables"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "fmm-definition"
          },
          {
            "url" : "value",
            "valueString" : "http://hl7.org/fhir/versions.html#maturity"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "propagate-status"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "excludelogbinaryformat"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueString" : "tabbed-snapshots"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-internal-dependency",
        "valueCode" : "hl7.fhir.uv.tools.r4#0.8.0"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "copyrightyear"
          },
          {
            "url" : "value",
            "valueString" : "2022+"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "releaselabel"
          },
          {
            "url" : "value",
            "valueString" : "ci-build"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "autoload-resources"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "path-liquid"
          },
          {
            "url" : "value",
            "valueString" : "template/liquid"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "path-liquid"
          },
          {
            "url" : "value",
            "valueString" : "input/liquid"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "path-qa"
          },
          {
            "url" : "value",
            "valueString" : "temp/qa"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "path-temp"
          },
          {
            "url" : "value",
            "valueString" : "temp/pages"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "path-output"
          },
          {
            "url" : "value",
            "valueString" : "output"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "path-suppressed-warnings"
          },
          {
            "url" : "value",
            "valueString" : "input/ignoreWarnings.txt"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "path-history"
          },
          {
            "url" : "value",
            "valueString" : "https://awatson1978.github.io/aerospace-medicine-ig/history.html"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "template-html"
          },
          {
            "url" : "value",
            "valueString" : "template-page.html"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "template-md"
          },
          {
            "url" : "value",
            "valueString" : "template-page-md.html"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "apply-contact"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "apply-context"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "apply-copyright"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "apply-jurisdiction"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "apply-license"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "apply-publisher"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "apply-version"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "apply-wg"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "active-tables"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "fmm-definition"
          },
          {
            "url" : "value",
            "valueString" : "http://hl7.org/fhir/versions.html#maturity"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "propagate-status"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "excludelogbinaryformat"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      },
      {
        "extension" : [
          {
            "url" : "code",
            "valueCode" : "tabbed-snapshots"
          },
          {
            "url" : "value",
            "valueString" : "true"
          }
        ],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
      }
    ],
    "grouping" : [
      {
        "id" : "CoreShared",
        "name" : "Core & Shared Infrastructure",
        "description" : "Core astronaut, location, device, organization, condition, procedure, risk, and shared mission-context profiles and extensions."
      },
      {
        "id" : "MissionsArtemis",
        "name" : "Missions: Artemis Program",
        "description" : "Artemis mission profiles, landing regions, devices, and Artemis II HRP health investigation profiles."
      },
      {
        "id" : "MissionsMars",
        "name" : "Missions: Mars Direct & Exploration",
        "description" : "Mars Direct and crewed Mars mission profiles, landing sites, devices, ISRU logs, and autonomous encounter profiles."
      },
      {
        "id" : "FlightReadiness",
        "name" : "Flight Readiness & NASA Medical Requirements",
        "description" : "FAA Form 8500-8, astronaut and analog screening questionnaires, gimbal screening, and NASA MRID questionnaires and terminology."
      },
      {
        "id" : "Radiation",
        "name" : "Radiation Tracking & Radioprotection",
        "description" : "Space radiation exposure, detector, cumulative dose, summary report, and radioprotective countermeasure profiles."
      },
      {
        "id" : "FitnessCardio",
        "name" : "Exercise, Fitness & Cardiovascular Countermeasures",
        "description" : "Exercise countermeasures, blood flow restriction training, LBNP/IJV hemodynamics, cardiac ECG, and musculoskeletal profiles."
      },
      {
        "id" : "NutritionMetabolic",
        "name" : "Nutrition, Glucose & Metabolic Monitoring",
        "description" : "Space nutrition intake, products, inventory, hydration, continuous glucose monitoring, hematology, and body temperature profiles."
      },
      {
        "id" : "MentalNeuro",
        "name" : "Behavioral Health, Sleep & Neuro-Ocular Monitoring",
        "description" : "Behavioral health states, cumulative stress, psychological countermeasures, sleep/circadian studies, motion sickness, and SANS ocular profiles."
      },
      {
        "id" : "DivingHyperbaric",
        "name" : "Diving, Neutral Buoyancy & Hyperbaric Medicine",
        "description" : "Neutral buoyancy training sessions, dive profiles, medical clearance, decompression sickness, and hyperbaric chamber/treatment profiles."
      },
      {
        "id" : "EnvironmentalEVA",
        "name" : "Environmental Monitoring, Planetary Protection, Biomanufacturing & EVA",
        "description" : "ECLSS and closed-biome telemetry models, planetary protection, BLiSS biomanufacturing, xEVAS suit logistics, and EVA DCS risk profiles."
      },
      {
        "id" : "AcuteOmics",
        "name" : "Space Telemedicine, Crew Rescue, Austere Care & Space Omics",
        "description" : "Telemedicine encounters/consults, crew evacuation/emergency response, austere surgery/POCUS, transfusion medicine, and multi-omics profiles."
      },
      {
        "id" : "Timekeeping",
        "name" : "Off-Earth Timekeeping",
        "description" : "Extensions, terminology, and search parameters for Mars Sol Date (MSD), Martian Common Era (MCE) calendar projections, and mission-relative sols."
      }
    ],
    "resource" : [
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "DiagnosticReport"
          }
        ],
        "reference" : {
          "reference" : "DiagnosticReport/CGM-Summary-14Day"
        },
        "name" : "14-Day CGM Summary Report",
        "description" : "14-day CGM summary report for spaceflight metabolic monitoring",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-cgm-summary"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/actigraphy-metric-cs"
        },
        "name" : "Actigraphy Metric Code System",
        "description" : "Metrics derived from wrist actigraphy for sleep-wake monitoring",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/actigraphy-metric-vs"
        },
        "name" : "Actigraphy Metric Value Set",
        "description" : "Actigraphy-derived metrics",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/actigraphy-observation"
        },
        "name" : "Actigraphy Observation",
        "description" : "Wrist actigraphy-derived sleep-wake and activity metrics during spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/advanced-dive-profile"
        },
        "name" : "Advanced Dive Profile",
        "description" : "Comprehensive dive profile with enhanced data collection and regulatory compliance",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/aerospace-behavioral-state-cs"
        },
        "name" : "Aerospace Behavioral State Code System",
        "description" : "Codes describing behavioral and psychological state parameters in aerospace missions.",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/location-type-vs"
        },
        "name" : "Aerospace Location Type",
        "description" : "Location types for lunar and planetary mission locations",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/location-type-cs"
        },
        "name" : "Aerospace Location Type",
        "description" : "Types of locations used in lunar and planetary mission records (landing sites, orbital stations, surface habitats, outposts, analog facilities)",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/aerospace-observation-category-cs"
        },
        "name" : "Aerospace Observation Category",
        "description" : "Observation categories for spacecraft and habitat telemetry that are not covered by the HL7 observation-category code system (operational, environmental, life-support)",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/Biomanufacturing-AlgaeCultivation-001"
        },
        "name" : "Algae Cultivation Procedure",
        "description" : "Chlorella vulgaris cultivation cycle in ISS photobioreactor",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/biomanufacturing-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/Bioreactor-Algae-001"
        },
        "name" : "Algae Photobioreactor",
        "description" : "Closed-loop algae photobioreactor for O2 production and CO2 fixation",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/bioreactor-device"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/artemis-all-devices-vs"
        },
        "name" : "All Artemis Devices",
        "description" : "Both certified and prototype Artemis devices (the complete Artemis device inventory)",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/mars-all-devices-vs"
        },
        "name" : "All Mars Mission Devices",
        "description" : "Both certified and prototype Mars devices",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-030"
        },
        "name" : "Almond butter",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-025"
        },
        "name" : "Almonds",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/antiemetic-care-plan"
        },
        "name" : "Antiemetic Care Plan",
        "description" : "Care plan for antiemetic prophylaxis and rescue protocols across mission phases",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/antiemetic-medication"
        },
        "name" : "Antiemetic Medication",
        "description" : "Antiemetic medications used for space motion sickness prophylaxis and treatment",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/antiemetic-administration"
        },
        "name" : "Antiemetic Medication Administration",
        "description" : "Record of antiemetic medication administration during space missions",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/antiemetic-medication-cs"
        },
        "name" : "Antiemetic Medication Code System",
        "description" : "Antiemetic medications used for space motion sickness prophylaxis and treatment",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/antiemetic-medication-vs"
        },
        "name" : "Antiemetic Medication Value Set",
        "description" : "Antiemetic medications for spaceflight use",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/antiemetic-protocol-cs"
        },
        "name" : "Antiemetic Protocol Code System",
        "description" : "Protocols for antiemetic administration in spaceflight contexts",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/antiemetic-protocol-vs"
        },
        "name" : "Antiemetic Protocol Value Set",
        "description" : "Antiemetic administration protocols",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/antioxidant-biomarker-cs"
        },
        "name" : "Antioxidant Biomarker Code System",
        "description" : "Biomarkers of oxidative stress and antioxidant status",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/antioxidant-biomarker-panel"
        },
        "name" : "Antioxidant Biomarker Panel",
        "description" : "Panel of oxidative stress and antioxidant status biomarkers for monitoring radioprotective countermeasure efficacy",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/antioxidant-biomarker-vs"
        },
        "name" : "Antioxidant Biomarker Value Set",
        "description" : "Oxidative stress and antioxidant biomarkers",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-008"
        },
        "name" : "Apple cider",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/AquariusUnderwaterLaboratory"
        },
        "name" : "Aquarius Underwater Laboratory",
        "description" : "NOAA's Aquarius underwater research station used for NEEMO missions",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ARCHeR-Actigraphy-FD5"
        },
        "name" : "ARCHeR Actigraphy - Flight Day 5",
        "description" : "Actigraphy data from ARCHeR investigation on flight day 5 showing circadian adaptation",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/archer-actigraphy-observation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/archer-actigraphy-observation"
        },
        "name" : "ARCHeR Actigraphy Observation",
        "description" : "Actigraphy observation from the Actigraphy for Circadian Health during Exploration Research (ARCHeR) investigation",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/areographic-coordinates"
        },
        "name" : "Areographic Coordinates",
        "description" : "Mars latitude and longitude for surface locations. Latitude is planetocentric. Longitude is planetocentric and east-positive, 0 <= longitude < 360 (the IAU convention used for modern Mars mapping). Software that uses formulas published with west-positive longitude, such as NASA's Mars24 local solar time equations, converts with longitudeWest = (360 - longitudeEast) mod 360.",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/ArtemisBaseCampHabitat"
        },
        "name" : "Artemis Base Camp Habitat",
        "description" : "Artemis lunar surface habitat module",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/artemis-certified-devices-vs"
        },
        "name" : "Artemis Certified Devices",
        "description" : "Flight-qualified Artemis mission hardware",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/artemis-certified-devices-cs"
        },
        "name" : "Artemis Certified Devices",
        "description" : "Flight-qualified hardware and systems used in Artemis missions (Orion, SLS, xEMU, Starship-HLS, CLPS landers, Gateway modules, LTV, radioisotope power units, etc.)",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/Artemis-IV-EVA-1"
        },
        "name" : "Artemis IV EVA-1",
        "description" : "First lunar surface EVA of Artemis IV mission at Malapert Massif",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/eva-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/Artemis-IV-EVA1-Radiation"
        },
        "name" : "Artemis IV EVA-1 Radiation Exposure",
        "description" : "Radiation dose during first lunar surface EVA (6.5 hours unshielded)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/artemis-radiation-exposure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/Artemis-IV-EVA-2"
        },
        "name" : "Artemis IV EVA-2",
        "description" : "Second lunar surface EVA of Artemis IV mission exploring shadowed crater",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/eva-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Encounter"
          }
        ],
        "reference" : {
          "reference" : "Encounter/Artemis-IV-Mission"
        },
        "name" : "Artemis IV Mission Encounter",
        "description" : "Encounter representing the entire Artemis IV mission from launch to splashdown",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "PlanDefinition"
          }
        ],
        "reference" : {
          "reference" : "PlanDefinition/Artemis-IV-Mission-Plan"
        },
        "name" : "Artemis IV Mission Plan",
        "description" : "Complete mission plan for Artemis IV including phases, timelines, and EVA schedules",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mission-plan"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "SupplyDelivery"
          }
        ],
        "reference" : {
          "reference" : "SupplyDelivery/ArtemisIV-SuitProvisioning-001"
        },
        "name" : "Artemis IV Suit Provisioning",
        "description" : "EVA suit provisioning record for Artemis IV lunar landing mission",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/eva-suit-provisioning-record"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/Artemis-IV-Translunar-Radiation"
        },
        "name" : "Artemis IV Translunar Radiation Exposure",
        "description" : "Cumulative radiation dose during 4-day translunar cruise",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/artemis-radiation-exposure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/artemis-landing-region-vs"
        },
        "name" : "Artemis Landing Regions",
        "description" : "Candidate Artemis III south pole landing regions for Location bindings",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/artemis-landing-region-cs"
        },
        "name" : "Artemis Landing Regions",
        "description" : "Candidate Artemis III landing regions near the lunar south pole (within 6° of pole, near permanently shadowed craters)",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/artemis-mission-vs"
        },
        "name" : "Artemis Missions",
        "description" : "All Artemis program missions I-XXX",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/artemis-mission-cs"
        },
        "name" : "Artemis Missions",
        "description" : "Historical and planned Artemis program missions with target destinations, launch dates, and status. Reflects the post-2026 replan in which Artemis III is a crewed low-Earth orbit test flight and Artemis IV is the first crewed lunar landing.",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/artemis-prototype-devices-vs"
        },
        "name" : "Artemis Prototype Devices",
        "description" : "Developmental and test Artemis hardware",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/artemis-prototype-devices-cs"
        },
        "name" : "Artemis Prototype Devices",
        "description" : "Developmental and test hardware not yet flight-certified: demo units, ground analogs, next-generation prototypes, and planned LunaNet, surface mobility, habitat, logistics, ISRU, and surface power infrastructure elements",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/artemis-radiation-exposure"
        },
        "name" : "Artemis Radiation Exposure",
        "description" : "Radiation exposure observation for deep space missions with GCR vs SPE differentiation and shielding context",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/artemis-radiation-measure-vs"
        },
        "name" : "Artemis Radiation Measures",
        "description" : "Dose measure codes for ArtemisRadiationExposure.code",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/artemis-radiation-measure-cs"
        },
        "name" : "Artemis Radiation Measures",
        "description" : "Observation and component codes used by the ArtemisRadiationExposure profile: dose measures and the contextual components (radiation source, shielding condition, tissue type). Radiation source values come from SpaceRadiationTypeCS.",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/astrodynamics-observation"
        },
        "name" : "Astrodynamics Observation",
        "description" : "An observation of a satellite or celestial object's orbital characteristics, using orbital elements.",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/AstronautFlightReadinessQuestionnaire"
        },
        "name" : "Astronaut and Space Tourist Medical Screening Questionnaire",
        "description" : "A medical screening form for astronaut or space tourism flight readiness, based on FAA Form 8500-8, NASA/ESA standards, and commercial vendor practices.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/astronaut"
        },
        "name" : "Astronaut Patient Profile",
        "description" : "Patient profile for astronauts and space travelers",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/autonomous-medical-encounter"
        },
        "name" : "Autonomous Medical Encounter",
        "description" : "Encounter profile for crew-led medical events with no real-time ground support due to communication delays",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Encounter"
          }
        ],
        "reference" : {
          "reference" : "Encounter/Emergency-Appendicitis-Sol189"
        },
        "name" : "Autonomous Medical Encounter - Appendicitis Sol 189",
        "description" : "Crew-led emergency appendectomy on Mars with 15-minute Earth communication delay",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/autonomous-medical-encounter"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/avatar-organ-chip"
        },
        "name" : "AVATAR Organ-on-Chip Device",
        "description" : "Organ-on-chip (microphysiological system) device from the AVATAR investigation for tissue-chip-based monitoring in spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-018"
        },
        "name" : "Barbecued beef brisket",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/barotrauma-assessment"
        },
        "name" : "Barotrauma Assessment",
        "description" : "Assessment of pressure-related injuries (barotrauma)",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/behavioral-biomarker-cs"
        },
        "name" : "Behavioral Biomarker Code System",
        "description" : "Codes for physiologic and digital biomarkers related to behavioral health and stress.",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/behavioral-health-metrics-vs"
        },
        "name" : "Behavioral Health Metrics Value Set",
        "description" : "Key behavioral health state metrics used in aerospace behavioral health monitoring.",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/behavioral-health-state"
        },
        "name" : "Behavioral Health State",
        "description" : "Point-in-time behavioral and psychological state assessment for aerospace missions.",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/behavioral-readiness-vs"
        },
        "name" : "Behavioral Readiness Assessment",
        "description" : "Value set for behavioral/psychological flight readiness outcomes.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/bfrt-activity-definition"
        },
        "name" : "BFRT Activity Definition",
        "description" : "Prescribed BFRT protocol defining exercise parameters, occlusion pressure targets, and sex-specific adaptations",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/bfrt-care-plan"
        },
        "name" : "BFRT Care Plan",
        "description" : "Care plan for blood flow restriction training addressing bone loss and muscle atrophy countermeasures",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/bfrt-device"
        },
        "name" : "BFRT Device",
        "description" : "Blood flow restriction training occlusion cuff device",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/bfrt-device-type-cs"
        },
        "name" : "BFRT Device Type Code System",
        "description" : "Types of blood flow restriction devices",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/bfrt-device-type-vs"
        },
        "name" : "BFRT Device Type Value Set",
        "description" : "BFRT device types",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/bfrt-outcome-cs"
        },
        "name" : "BFRT Outcome Code System",
        "description" : "Outcome measures for blood flow restriction training effectiveness",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/bfrt-outcome-observation"
        },
        "name" : "BFRT Outcome Observation",
        "description" : "Outcome measurements from blood flow restriction training including musculoskeletal and bone biomarkers",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/bfrt-outcome-vs"
        },
        "name" : "BFRT Outcome Value Set",
        "description" : "BFRT outcome measures",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/BFRT-Pneumatic-Cuff-001"
        },
        "name" : "BFRT Pneumatic Cuff Device",
        "description" : "Pneumatic occlusion cuff for blood flow restriction training on ISS",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/bfrt-device"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/bfrt-procedure"
        },
        "name" : "BFRT Procedure",
        "description" : "Blood flow restriction training session performed in microgravity or partial gravity",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/bfrt-protocol-cs"
        },
        "name" : "BFRT Protocol Code System",
        "description" : "Blood flow restriction training protocol types for microgravity exercise countermeasures",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/bfrt-protocol-vs"
        },
        "name" : "BFRT Protocol Value Set",
        "description" : "Blood flow restriction training protocol types",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/biobank-location"
        },
        "name" : "Biobank Location",
        "description" : "Storage location details for astronaut biobank specimens",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/biological-feedstock"
        },
        "name" : "Biological Feedstock",
        "description" : "Biological feedstock or bioproduct used in or produced by biomanufacturing processes",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/biomanufacturing-metric-cs"
        },
        "name" : "Biomanufacturing Metric Code System",
        "description" : "Component codes for biomanufacturing output observations",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/biomanufacturing-procedure"
        },
        "name" : "Biomanufacturing Procedure",
        "description" : "Biomanufacturing process execution for ISRU or life support production",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/biomanufacturing-process-cs"
        },
        "name" : "Biomanufacturing Process Code System",
        "description" : "Biomanufacturing processes for in-situ resource utilization and life support",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/biomanufacturing-process-vs"
        },
        "name" : "Biomanufacturing Process Value Set",
        "description" : "Biomanufacturing process types",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/bioreactor-device"
        },
        "name" : "Bioreactor Device",
        "description" : "Bioreactor device for in-situ biomanufacturing including photobioreactors and fermentation vessels",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/Biosphere2UnderseaHabitat"
        },
        "name" : "Biosphere 2 Undersea Habitat",
        "description" : "University of Arizona Biosphere 2 analog training facility",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/BLiSS-O2-Production-001"
        },
        "name" : "BLiSS O2 Production Output",
        "description" : "Daily O2 production observation from algae photobioreactor",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/bliss-resource-output"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/bliss-output-cs"
        },
        "name" : "BLiSS Output Code System",
        "description" : "Bioregenerative Life Support System (BLiSS) output types",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/bliss-output-vs"
        },
        "name" : "BLiSS Output Value Set",
        "description" : "Bioregenerative life support output types",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/bliss-resource-output"
        },
        "name" : "BLiSS Resource Output",
        "description" : "Observation of bioregenerative life support system resource output quantities and rates",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/BlueOriginWestTexas"
        },
        "name" : "Blue Origin West Texas Facility",
        "description" : "Blue Origin suborbital flight operations",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/Body-Temp-FD30-Morning"
        },
        "name" : "Body Temperature - Flight Day 30 Morning",
        "description" : "Oral body temperature measurement on flight day 30 during morning circadian nadir",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-body-temperature"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/StarlinerCalypso"
        },
        "name" : "Boeing Starliner Calypso",
        "description" : "Boeing CST-100 Starliner spacecraft",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-vehicle"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/bone-density-site-vs"
        },
        "name" : "Bone Density Measurement Site Value Set",
        "description" : "Anatomical sites for BMD measurement",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/bone-density-method-cs"
        },
        "name" : "Bone Density Method Code System",
        "description" : "Methods for bone mineral density measurement in spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/bone-density-method-vs"
        },
        "name" : "Bone Density Method Value Set",
        "description" : "Methods for BMD measurement",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/bone-density-observation"
        },
        "name" : "Bone Density Observation",
        "description" : "Bone mineral density measurement during spaceflight with method, site, and T/Z-score components",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-014"
        },
        "name" : "Breakfast sausage",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-019"
        },
        "name" : "Broccoli au gratin",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/BrooksAltitudeChamber"
        },
        "name" : "Brooks Altitude Chamber",
        "description" : "High-altitude environmental training facility",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/BrooksAerospaceMedicine"
        },
        "name" : "Brooks School of Aerospace Medicine",
        "description" : "USAF School of Aerospace Medicine hyperbaric facility",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/Butterfly-iQ3-001"
        },
        "name" : "Butterfly iQ3 Ultrasound",
        "description" : "Butterfly iQ3 point-of-care ultrasound for IJV cross-sectional area and flow assessment",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/ultrasound-monitoring-device"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-023"
        },
        "name" : "Butternut squash",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-038"
        },
        "name" : "Cake",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/calorie-deficit-assessment"
        },
        "name" : "Calorie Deficit Assessment",
        "description" : "Quantifies acute and cumulative calorie deficits for astronauts",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/calorie-deficit-risk-vs"
        },
        "name" : "Calorie Deficit Risk Levels",
        "description" : "Risk categorization for caloric deficits",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/calorie-deficit-risk-cs"
        },
        "name" : "Calorie Deficit Risk Levels",
        "description" : "Risk categorization for caloric deficits",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-039"
        },
        "name" : "Candy-coated almonds",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/cardiac-monitoring-cs"
        },
        "name" : "Cardiac Monitoring Code System",
        "description" : "Cardiac monitoring parameters for spaceflight ECG assessment",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/cardiac-monitoring-vs"
        },
        "name" : "Cardiac Monitoring Value Set",
        "description" : "Cardiac monitoring parameters",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/cardiovascular-fitness"
        },
        "name" : "Cardiovascular Fitness Assessment",
        "description" : "Assessment of cardiovascular fitness for diving",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-026"
        },
        "name" : "Cashews",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-024"
        },
        "name" : "Cauliflower au gratin",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/cgm-device-type-cs"
        },
        "name" : "CGM Device Type Code System",
        "description" : "Types of continuous glucose monitoring devices",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/cgm-device-type-vs"
        },
        "name" : "CGM Device Type Value Set",
        "description" : "Types of CGM devices",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/CGM-Reading-FD15"
        },
        "name" : "CGM Glucose Reading - Flight Day 15",
        "description" : "Single CGM glucose reading on flight day 15 with summary metrics",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-cgm-observation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/cgm-metrics-vs"
        },
        "name" : "CGM Metrics Value Set",
        "description" : "Standardized CGM metrics",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/CHESAUnderseaLaboratory"
        },
        "name" : "CHESA Undersea Laboratory",
        "description" : "Commercial underwater training facility",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-037"
        },
        "name" : "Chocolate",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-004"
        },
        "name" : "Chocolate breakfast drink",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-028"
        },
        "name" : "Chocolate spread",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-035"
        },
        "name" : "Cinnamon",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/circadian-phase"
        },
        "name" : "Circadian Phase",
        "description" : "Circadian rhythm phase at the time of observation",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/circadian-phase-cs"
        },
        "name" : "Circadian Phase Code System",
        "description" : "Circadian rhythm phases for contextualizing temperature and physiological measurements",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/circadian-phase-vs"
        },
        "name" : "Circadian Phase Value Set",
        "description" : "Circadian rhythm phases",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/circadian-rhythm-assessment"
        },
        "name" : "Circadian Rhythm Assessment",
        "description" : "Assessment of circadian rhythm parameters during spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/circadian-assessment-cs"
        },
        "name" : "Circadian Rhythm Assessment Code System",
        "description" : "Parameters for circadian rhythm assessment in spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/circadian-assessment-vs"
        },
        "name" : "Circadian Rhythm Assessment Value Set",
        "description" : "Circadian rhythm assessment parameters",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-040"
        },
        "name" : "Cobbler",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-010"
        },
        "name" : "Cocoa",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-001"
        },
        "name" : "Coffee",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/cognitive-performance-indicators-vs"
        },
        "name" : "Cognitive Performance Indicators Value Set",
        "description" : "Cognitive and vigilance performance indicators relevant to operational readiness.",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-equipment"
        },
        "name" : "Commercial Space Equipment",
        "description" : "Base device profile for commercial space equipment.",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/communication-delay"
        },
        "name" : "Communication Delay",
        "description" : "Earth-Mars light-time delay for data transmission context",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/communication-latency"
        },
        "name" : "Communication Latency",
        "description" : "One-way signal latency for telemedicine encounters, complementing the Mars-specific CommunicationDelay extension with general-purpose latency tracking",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/communication-session-assessment"
        },
        "name" : "Communication Session Assessment",
        "description" : "Assessment of communication system performance during underwater training",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/communication-systems"
        },
        "name" : "Communication Systems Used",
        "description" : "Communication systems and protocols used during training",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/complication-monitoring"
        },
        "name" : "Complication Monitoring",
        "description" : "Monitoring for treatment complications",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Condition"
          }
        ],
        "reference" : {
          "reference" : "Condition/ConditionAsphyxiation"
        },
        "name" : "Condition - Asphyxiation",
        "description" : "Oxygen deprivation",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-condition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Condition"
          }
        ],
        "reference" : {
          "reference" : "Condition/ConditionBluntTrauma"
        },
        "name" : "Condition - Blunt Trauma",
        "description" : "Blunt injury (disorder)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-condition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Condition"
          }
        ],
        "reference" : {
          "reference" : "Condition/ConditionBurn"
        },
        "name" : "Condition - Burn",
        "description" : "Burn injury (morphologic abnormality)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-condition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Condition"
          }
        ],
        "reference" : {
          "reference" : "Condition/ConditionHeartAttack"
        },
        "name" : "Condition - Heart Attack",
        "description" : "Myocardial infarction (disorder)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-condition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Condition"
          }
        ],
        "reference" : {
          "reference" : "Condition/ConditionHypoxia"
        },
        "name" : "Condition - Hypoxia",
        "description" : "Oxygen deprivation",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-condition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Condition"
          }
        ],
        "reference" : {
          "reference" : "Condition/ConditionOccularDegeneration"
        },
        "name" : "Condition - Occular Degeneration",
        "description" : "Microgravity induced occular degeneration.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-condition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Condition"
          }
        ],
        "reference" : {
          "reference" : "Condition/ConditionOsteoporosis"
        },
        "name" : "Condition - Osteoporosis",
        "description" : "Microgravity induced bone loss.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-condition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Condition"
          }
        ],
        "reference" : {
          "reference" : "Condition/ConditionRadiationExposure"
        },
        "name" : "Condition - Radiation Exposure",
        "description" : "Radiation exposure (rads)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-condition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Condition"
          }
        ],
        "reference" : {
          "reference" : "Condition/ConditionSmokeInhalation"
        },
        "name" : "Condition - Smoke Inhalation",
        "description" : "Smoke inhalation injury (disorder)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-condition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Condition"
          }
        ],
        "reference" : {
          "reference" : "Condition/ConditionStroke"
        },
        "name" : "Condition - Stroke",
        "description" : "Cerebrovascular accident (disorder)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-condition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/cgm-metrics-cs"
        },
        "name" : "Continuous Glucose Monitoring Metrics Code System",
        "description" : "Standardized CGM metrics for spaceflight metabolic monitoring",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-036"
        },
        "name" : "Cookies",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-015"
        },
        "name" : "Couscous with nuts",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/crew-coordination"
        },
        "name" : "Crew Coordination Assessment",
        "description" : "Assessment of crew coordination during simulation",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/CrewDragonEndeavour"
        },
        "name" : "Crew Dragon Endeavour",
        "description" : "SpaceX Crew Dragon spacecraft Endeavour",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-vehicle"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/CrewDragonResilience"
        },
        "name" : "Crew Dragon Resilience",
        "description" : "SpaceX Crew Dragon spacecraft Resilience",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-vehicle"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/radiation-detector-example"
        },
        "name" : "Crew Personal Dosimeter (example)",
        "description" : "Electronic personal dosimeter worn by the example astronaut during an ISS increment.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/radiation-detector"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/CSADavidFloridaLaboratory"
        },
        "name" : "CSA David Florida Laboratory",
        "description" : "Canadian Space Agency testing facility",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/neutral-buoyancy-facility"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/CSALifeSciencesResearch"
        },
        "name" : "CSA Life Sciences Research",
        "description" : "Canadian Space Agency life sciences research division",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/cumulative-radiation-dose"
        },
        "name" : "Cumulative Radiation Dose",
        "description" : "Cumulative radiation dose over daily, weekly, 30-day, annual, mission and career periods.",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/CumulativeDose-Transit"
        },
        "name" : "Cumulative Radiation Dose - Outbound Transit",
        "description" : "Cumulative galactic cosmic radiation dose accumulated by Commander Chen during the 6-month outbound Earth-Mars transit",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/cumulative-radiation-dose"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/cumulative-radiation-dose-example"
        },
        "name" : "Cumulative Radiation Dose, ISS Expedition 75 (example)",
        "description" : "Dose-equivalent accumulated over the first 180 days of an ISS increment, with rolling-period and career totals.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/cumulative-radiation-dose"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/cumulative-stress-burden"
        },
        "name" : "Cumulative Stress Burden",
        "description" : "Longitudinal, integrated measure of cumulative stress burden analogous to cumulative radiation dose.",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/space-radiation-exposure-example"
        },
        "name" : "Daily Radiation Exposure, ISS Flight Day 45 (example)",
        "description" : "One day of dose-equivalent measured by the crew personal dosimeter, with organ-dose and dose-rate components.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-radiation-exposure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/dcs-risk-vs"
        },
        "name" : "DCS Risk Value Set",
        "description" : "DCS risk factors and outcomes",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/decompression-algorithm"
        },
        "name" : "Decompression Algorithm Used",
        "description" : "The specific decompression algorithm or table used",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/decompression-procedures-vs"
        },
        "name" : "Decompression Procedures",
        "description" : "Standardized decompression procedures and protocols",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/decompression-protocol"
        },
        "name" : "Decompression Protocol",
        "description" : "Standardized decompression procedures for diving operations and space analog training",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/decompression-protocol-cs"
        },
        "name" : "Decompression Protocols and Procedures",
        "description" : "Standardized decompression protocols and safety procedures",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/decompression-sickness"
        },
        "name" : "Decompression Sickness",
        "description" : "Decompression sickness occurring during diving or altitude training",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/dcs-risk-assessment"
        },
        "name" : "Decompression Sickness Risk Assessment",
        "description" : "Individual DCS susceptibility assessment for EVA planning",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/dcs-risk-cs"
        },
        "name" : "Decompression Sickness Risk Code System",
        "description" : "Decompression sickness risk factors and outcomes for EVA risk assessment",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/UsDeptOfDefence"
        },
        "name" : "Department of Defense",
        "description" : "Organization - Department of Defense",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/derived-from-group"
        },
        "name" : "Derived From Activity Group",
        "description" : "Links aggregated metrics to source activity group observations",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceAirLock"
        },
        "name" : "Device - Air Lock",
        "description" : "Air Lock",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/AscentEntrySpacesuit"
        },
        "name" : "Device - Ascent/Entry Spacesuit",
        "description" : "Ascent/Entry Spacesuit",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/AstroSpacesuit"
        },
        "name" : "Device - Astro Spacesuit",
        "description" : "Astro Spacesuit",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/CislunarHighwayPatrolSystem"
        },
        "name" : "Device - Cislunar Highway Patrol System",
        "description" : "Space traffic patrol system",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceCyberTruck"
        },
        "name" : "Device - Cyber Truck",
        "description" : "Cyber truck",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DreamChaserVehicle"
        },
        "name" : "Device - Dream Chaser",
        "description" : "Space Vehicle",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceFlightRecorder"
        },
        "name" : "Device - Flight Recorder (FHIR)",
        "description" : "Mission flight recorder that monitors astronaut and passenger activities.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceFlightSuit"
        },
        "name" : "Device - Flight Suit",
        "description" : "Flight suit for space travel.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceHospitalBed"
        },
        "name" : "Device - Hospital Bed",
        "description" : "General hospital bed.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/JamesWebTelescope"
        },
        "name" : "Device - James Webb Telescope",
        "description" : "Deep space telescope at Lagrange Point 2",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceRadiotelescope"
        },
        "name" : "Device - Lunar Crater Radio Telescope",
        "description" : "Lunar Crater Radio Telescope",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceLunarRover"
        },
        "name" : "Device - Lunar Rover",
        "description" : "Lunar rover",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceOrbitalReef"
        },
        "name" : "Device - Orbital Reef",
        "description" : "Space Station",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceSmartClothing"
        },
        "name" : "Device - Smart Clothing",
        "description" : "ECG enabled undershirt",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceSpaceGarage"
        },
        "name" : "Device - Space Garage",
        "description" : "Space Garage",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceSpaceSuit"
        },
        "name" : "Device - Space Suit",
        "description" : "Environmental suit for extra-vehicular operations.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceSpaceTent"
        },
        "name" : "Device - Space Tent",
        "description" : "Space Tent",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceTelehealthMonitor"
        },
        "name" : "Device - Telehealth Monitor",
        "description" : "Monitoring terminal that supports both video conferencing and streaming vital sign signals.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/DeviceVitalSignsMonitor"
        },
        "name" : "Device - Vital Signs Monitor",
        "description" : "Vital signs monitor (heart rate, respiration, blood pressure, temperature).",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/xEMUSpacesuit"
        },
        "name" : "Device - xEMU Spacesuit",
        "description" : "xEMU Spacesuit",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/xEVASSpacesuit"
        },
        "name" : "Device - xEVAS Spacesuit",
        "description" : "xEVAS Spacesuit",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/CGM-Dexcom-G7-001"
        },
        "name" : "Dexcom G7 CGM Device",
        "description" : "Dexcom G7 continuous glucose monitor used during ISS expedition",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-cgm-device"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/Sterilization-DHMR-001"
        },
        "name" : "DHMR Sterilization at 112C/30hr",
        "description" : "Dry heat microbial reduction sterilization of Mars lander component at 112°C for 30 hours",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/sterilization-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/dive-medical-clearance"
        },
        "name" : "Dive Medical Clearance",
        "description" : "Medical clearance examination for diving operations",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/dive-profile"
        },
        "name" : "Dive Profile",
        "description" : "Comprehensive dive profile including depth, time, and environmental data",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/regulatory-compliance-cs"
        },
        "name" : "Diving and Space Medicine Regulatory Compliance",
        "description" : "Regulatory standards and compliance codes for diving and space medicine",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/diving-equipment"
        },
        "name" : "Diving Equipment",
        "description" : "Equipment used for diving operations and underwater training",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/diving-contraindications"
        },
        "name" : "Diving Medical Contraindications",
        "description" : "Medical conditions that contraindicate diving",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/diving-contraindicated-conditions-vs"
        },
        "name" : "Diving Medical Contraindications",
        "description" : "Medical conditions that contraindicate diving activities",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/diving-medical-examinations-vs"
        },
        "name" : "Diving Medical Examinations",
        "description" : "Types of medical examinations for diving fitness",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/diving-medicine-cs"
        },
        "name" : "Diving Medicine Code System",
        "description" : "Medical codes specific to diving medicine and hyperbaric treatments",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/DLRAerospaceMedicine"
        },
        "name" : "DLR Institute of Aerospace Medicine",
        "description" : "German Aerospace Center medical research institute",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/dosimeter-type-vs"
        },
        "name" : "Dosimeter Types",
        "description" : "Types of radiation dosimeters",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Specimen"
          }
        ],
        "reference" : {
          "reference" : "Specimen/DBS-Specimen-001"
        },
        "name" : "Dried Blood Spot Specimen with Biobank Metadata",
        "description" : "Dried blood spot specimen collected in-flight and stored in astronaut biobank",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/EarthMoonL4L5Stations"
        },
        "name" : "Earth-Moon L4/L5 Stations",
        "description" : "Space habitats at Earth-Moon Lagrange points",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/ecg-interpretation-vs"
        },
        "name" : "ECG Interpretation Results",
        "description" : "Value set for ECG interpretation outcomes.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/EdwardsAirForceBase"
        },
        "name" : "Edwards Air Force Base",
        "description" : "USAF Test Pilot School and aerospace medicine research",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/emergency-care-plan"
        },
        "name" : "Emergency Care Plan",
        "description" : "Evacuation and contingency plan addressing spaceflight emergency conditions",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/Emergency-DragonReturn-001"
        },
        "name" : "Emergency Dragon Return",
        "description" : "Emergency return to Earth via Crew Dragon following depressurization event",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/emergency-evacuation-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/emergency-evacuation-procedure"
        },
        "name" : "Emergency Evacuation Procedure",
        "description" : "Emergency evacuation or abort action performed during spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/emergency-procedures"
        },
        "name" : "Emergency Procedures",
        "description" : "Emergency decompression procedures if applicable",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/underwater-emergency-response-ext"
        },
        "name" : "Emergency Response Assessment",
        "description" : "Assessment of emergency response procedures",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/emergency-response-cs"
        },
        "name" : "Emergency Response Code System",
        "description" : "Emergency response and evacuation options for spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/response-time"
        },
        "name" : "Emergency Response Time",
        "description" : "Time from emergency recognition to response initiation",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/emergency-response-vs"
        },
        "name" : "Emergency Response Value Set",
        "description" : "Emergency response and evacuation options",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/emergency-risk-assessment"
        },
        "name" : "Emergency Risk Assessment",
        "description" : "Probability prediction for spaceflight emergency types to support contingency planning",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/energy-expenditure"
        },
        "name" : "Energy Expenditure",
        "description" : "Total daily energy expenditure in kcal/day",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/enhanced-hyperbaric-treatment"
        },
        "name" : "Enhanced Hyperbaric Treatment",
        "description" : "Comprehensive hyperbaric oxygen therapy with full monitoring and safety protocols",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/environmental-conditions"
        },
        "name" : "Environmental Conditions",
        "description" : "Environmental conditions during training session",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/environmental-factors"
        },
        "name" : "Environmental Factors",
        "description" : "Environmental conditions affecting decompression requirements",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/environmental-monitoring"
        },
        "name" : "Environmental Monitoring",
        "description" : "Profile for environmental monitoring.",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:logical"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/EnvironmentalMonitoringLogicalModel"
        },
        "name" : "Environmental Monitoring API for Closed Biome Systems",
        "description" : "A logical model representing the comprehensive environmental monitoring parameters for closed biome systems, including space habitats, lunar/Mars colonies, and Earth-based smart greenhouses.",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/ESACentrfugeCologne"
        },
        "name" : "ESA Human Centrifuge",
        "description" : "European Space Agency centrifuge facility",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/EuropeanAstronautCentreNBL"
        },
        "name" : "European Astronaut Centre NBL",
        "description" : "ESA's neutral buoyancy facility in Cologne, Germany",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/neutral-buoyancy-facility"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/eva-number"
        },
        "name" : "EVA Number",
        "description" : "Sequential EVA identifier within a mission (e.g., EVA-1, EVA-2)",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/eva-suit-inventory-metric-cs"
        },
        "name" : "EVA Suit Inventory Metric Code System",
        "description" : "Component codes for EVA suit inventory and readiness observations",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/eva-suit-provisioning-record"
        },
        "name" : "EVA Suit Provisioning Record",
        "description" : "Logistics record for EVA suit provisioning, delivery, and positioning",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/eva-suit-state-cs"
        },
        "name" : "EVA Suit State Code System",
        "description" : "Operational states of EVA suit systems",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/eva-suit-state-vs"
        },
        "name" : "EVA Suit State Value Set",
        "description" : "EVA suit operational states",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/evidence-source"
        },
        "name" : "Evidence Source",
        "description" : "Links clinical data to research evidence sources such as SHARED database entries or PubMed references",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/evs-units-vs"
        },
        "name" : "EVS Units",
        "description" : "Units for Exercise Vital Sign measurements",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Patient"
          }
        ],
        "reference" : {
          "reference" : "Patient/ExampleAstronaut"
        },
        "name" : "Example Astronaut",
        "description" : "Example astronaut for testing radiation tracking",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/astronaut"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/ExampleDiveMedicalClearance"
        },
        "name" : "Example Dive Medical Clearance",
        "description" : "Example medical clearance for diving operations",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/dive-medical-clearance"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/ExampleHyperbaricChamber"
        },
        "name" : "Example Hyperbaric Chamber",
        "description" : "Example hyperbaric chamber facility",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/hyperbaric-chamber"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/ExampleNeutralBuoyancySession"
        },
        "name" : "Example Neutral Buoyancy Training Session",
        "description" : "Example of a typical neutral buoyancy training session",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/neutral-buoyancy-session"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ExampleDiveProfile"
        },
        "name" : "Example Training Dive Profile",
        "description" : "Example dive profile from neutral buoyancy training",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/dive-profile"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/exercise-device"
        },
        "name" : "Exercise Device",
        "description" : "Reference to the exercise equipment used (e.g., T2 Treadmill, ARED, CEVIS)",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/expanded-specimen-type-cs"
        },
        "name" : "Expanded Specimen Type Code System",
        "description" : "Specimen types for astronaut biobank and multi-omics analysis",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/expanded-specimen-type-vs"
        },
        "name" : "Expanded Specimen Type Value Set",
        "description" : "Specimen types for astronaut biobank",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/eva-procedure"
        },
        "name" : "Extravehicular Activity Procedure",
        "description" : "Record of an Artemis mission EVA (moonwalk) with duration, location, participants, suit device, and metabolic data",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/FAA8500Questionnaire"
        },
        "name" : "FAA Form 8500-8 Questionnaire",
        "description" : "FAA Form 8500-8 Application for Airman Medical Certificate converted to FHIR Questionnaire format",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/FDI-Components-001"
        },
        "name" : "FDI Observation with All Components",
        "description" : "Flow Directionality Index observation with all five component measurements",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/flow-directionality-index-observation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/fitness-assessment-result-vs"
        },
        "name" : "Fitness Assessment Results",
        "description" : "Value set for fitness test termination criteria and outcomes.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/flight-day"
        },
        "name" : "Flight Day",
        "description" : "Flight day number relative to launch. Negative values indicate pre-flight countdown days (L-N), 0 indicates launch day, and positive values indicate in-flight days (FD+N). Pair with MissionPhase for post-flight recovery intervals (R+N).",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/flow-directionality-index-observation"
        },
        "name" : "Flow Directionality Index Observation",
        "description" : "FDI calculation with component times: FDI = ((t_forward - t_retrograde) / T_total) * (1 - t_zero / T_total). Range [-1, 1].",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/GShockEligibility"
        },
        "name" : "G-SHOCK Centrifugal Trainer Eligibility Questionnaire",
        "description" : "Pre-training screening questionnaire to determine eligibility for G-SHOCK multi-axis gimbal training",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/gimbal-contraindicated-conditions-vs"
        },
        "name" : "Gimbal Contraindications",
        "description" : "Contraindicated conditions for riding a multi-axis gimbal",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/gimbal-screening"
        },
        "name" : "Gimbal Screening",
        "description" : "Screening bundle for Multi-Axis Gimbal training device.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-017"
        },
        "name" : "Granola with blueberries",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/gravity-context"
        },
        "name" : "Gravity Context",
        "description" : "Gravitational environment in which the observation, condition, or procedure occurred",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/gravity-context-cs"
        },
        "name" : "Gravity Context Code System",
        "description" : "Gravitational environment contexts for observations and procedures",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/gravity-context-vs"
        },
        "name" : "Gravity Context Value Set",
        "description" : "Gravitational environments for clinical context",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/graybiel-severity-cs"
        },
        "name" : "Graybiel Motion Sickness Severity Scale",
        "description" : "Modified Graybiel scale for grading motion sickness severity in spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/graybiel-severity-vs"
        },
        "name" : "Graybiel Motion Sickness Severity Value Set",
        "description" : "Graybiel severity grades for motion sickness",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-002"
        },
        "name" : "Green tea",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/HabitatEnvironment-Sol125"
        },
        "name" : "Habitat Environmental Conditions - Sol 125",
        "description" : "Atmospheric monitoring inside Mars habitat on Sol 125",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/habitat-environmental-observation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/habitat-environmental-observation"
        },
        "name" : "Habitat Environmental Monitoring",
        "description" : "Observation of environmental conditions inside Mars habitat (pressure, O2, CO2, temperature, humidity, dust)",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/habitat-location"
        },
        "name" : "Habitat Location",
        "description" : "Location profile for lunar habitats, Gateway modules, and landing sites with selenographic coordinates and region code",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/harness-load"
        },
        "name" : "Harness Load",
        "description" : "Percentage of body weight applied by harness during treadmill exercise",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-034"
        },
        "name" : "Honey",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-031"
        },
        "name" : "Hot sauce",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/crewed-mars-missions-vs"
        },
        "name" : "Human Mars Mission Plans",
        "description" : "Proposed and conceptual human mission architectures to Mars",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/crewed-mars-missions-cs"
        },
        "name" : "Human Mars Mission Plans",
        "description" : "Proposed or conceptual human mission architectures to Mars (Mars Direct, NASA DRMs, SpaceX, etc.)",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/hydration-deficit"
        },
        "name" : "Hydration Deficit",
        "description" : "Daily hydration deficit in liters per day",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/hydration-type-cs"
        },
        "name" : "Hydration Product Types",
        "description" : "Types of hydration products used in space",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/hydration-status-observation"
        },
        "name" : "Hydration Status Observation",
        "description" : "Hydration status monitoring for space missions",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/hydration-type-vs"
        },
        "name" : "Hydration Types",
        "description" : "Types of hydration products used in space",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/hyperbaric-chamber"
        },
        "name" : "Hyperbaric Chamber",
        "description" : "A medical facility equipped with a hyperbaric chamber for pressurized treatment",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/hyperbaric-capabilities"
        },
        "name" : "Hyperbaric Chamber Capabilities",
        "description" : "Specific capabilities of the hyperbaric chamber",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/hyperbaric-capabilities-vs"
        },
        "name" : "Hyperbaric Chamber Capabilities",
        "description" : "Capabilities available in hyperbaric chambers",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/hyperbaric-capabilities-cs"
        },
        "name" : "Hyperbaric Chamber Capabilities",
        "description" : "Capabilities and services available in hyperbaric chambers",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/chamber-configuration"
        },
        "name" : "Hyperbaric Chamber Configuration",
        "description" : "Configuration and setup of the hyperbaric chamber",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/chamber-type"
        },
        "name" : "Hyperbaric Chamber Type",
        "description" : "Type of hyperbaric chamber (monoplace, multiplace, etc.)",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/hyperbaric-chamber-type-vs"
        },
        "name" : "Hyperbaric Chamber Types",
        "description" : "Types of hyperbaric chambers",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/hyperbaric-chamber-type-cs"
        },
        "name" : "Hyperbaric Chamber Types",
        "description" : "Types of hyperbaric chambers",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/hyperbaric-treatment"
        },
        "name" : "Hyperbaric Treatment",
        "description" : "Hyperbaric oxygen therapy or chamber treatment",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/HyperbaricChamberFacility"
        },
        "name" : "Hyperbaric Treatment Chamber",
        "description" : "Hyperbaric medicine treatment facility",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/treatment-table"
        },
        "name" : "Hyperbaric Treatment Table",
        "description" : "Specific treatment table used (e.g., USN Table 6)",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/IJV-Flow-During-LBNP-001"
        },
        "name" : "IJV Flow During LBNP (FDI = 0.85)",
        "description" : "Internal jugular vein flow observation with FDI of 0.85 during LBNP at -30 mmHg",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/internal-jugular-vein-flow-observation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/ijv-flow-grade-cs"
        },
        "name" : "IJV Flow Grade Code System",
        "description" : "Internal jugular vein flow grading system based on spectral pulse-wave Doppler assessment",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/ijv-flow-grade-vs"
        },
        "name" : "IJV Flow Grade Value Set",
        "description" : "Internal jugular vein flow grades",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/immune-biomarker-cs"
        },
        "name" : "Immune Biomarker Code System",
        "description" : "Immune function biomarkers monitored during spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/immune-biomarker-panel"
        },
        "name" : "Immune Biomarker Panel",
        "description" : "Panel of immune function biomarkers for monitoring spaceflight-associated immune dysregulation",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/Immune-Panel-PreFlight"
        },
        "name" : "Immune Biomarker Panel - Pre-flight Baseline",
        "description" : "Pre-flight baseline immune biomarker panel for Artemis IV crew member",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/immune-biomarker-panel"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/immune-biomarker-vs"
        },
        "name" : "Immune Biomarker Value Set",
        "description" : "Immune function biomarkers",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Contract"
          }
        ],
        "reference" : {
          "reference" : "Contract/SpaceTourismTravelInsuranceContract"
        },
        "name" : "Insurance - Contract",
        "description" : "Draft example of space tourist insurance coverage.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-insurance-contract"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "InsurancePlan"
          }
        ],
        "reference" : {
          "reference" : "InsurancePlan/SpaceTourismTravelInsurance"
        },
        "name" : "Insurance - Plan",
        "description" : "Space tourist insurance plan.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-insurance"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/internal-jugular-vein-area-observation"
        },
        "name" : "Internal Jugular Vein Area Observation",
        "description" : "IJV cross-sectional area measured by ultrasound at end-diastole",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/internal-jugular-vein-flow-observation"
        },
        "name" : "Internal Jugular Vein Flow Observation",
        "description" : "IJV flow grade and Flow Directionality Index assessment via spectral pulse-wave Doppler",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/internal-jugular-vein-pressure-observation"
        },
        "name" : "Internal Jugular Vein Pressure Observation",
        "description" : "IJV pressure measurement using ultrasound vessel wall near-closure method",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/inventory-risk-flag"
        },
        "name" : "Inventory Risk Flag",
        "description" : "Risk level for nutrition inventory status",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/isolation-risk"
        },
        "name" : "Isolation Risk Factor",
        "description" : "Captures isolation and confinement risk factors affecting behavioral health",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/isolation-syndrome-factor-cs"
        },
        "name" : "Isolation Syndrome Factor Code System",
        "description" : "Factors contributing to isolation, confinement, and psychosocial risk in aerospace missions.",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/isolation-syndrome-factors-vs"
        },
        "name" : "Isolation Syndrome Factors Value Set",
        "description" : "Risk factors related to isolation and confinement that affect behavioral health.",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/isru-metrics-cs"
        },
        "name" : "ISRU Metrics",
        "description" : "Measurement codes for in-situ resource utilization (ISRU) propellant production logs",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/isru-production-log"
        },
        "name" : "ISRU Production Log",
        "description" : "Tracking ISRU propellant production (CH4/O2) for Mars return journey",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISRU-Production-Sol210"
        },
        "name" : "ISRU Production Log - Sol 210",
        "description" : "Cumulative propellant production by Sol 210 (7 months operation)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/isru-production-log"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/ISRU-Plant-Jezero-1"
        },
        "name" : "ISRU Propellant Production Plant",
        "description" : "In-situ resource utilization plant for CH4/O2 production from Martian atmosphere",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/isru-status"
        },
        "name" : "ISRU System Status",
        "description" : "In-Situ Resource Utilization system status and propellant production levels",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISS-AnxietyAssessment-PreEVA"
        },
        "name" : "ISS Anxiety Assessment - Pre-EVA",
        "description" : "Pre-EVA anxiety assessment with HRV biomarker showing elevated stress.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/behavioral-health-state"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/ISS-BrightLightTherapy-Week8"
        },
        "name" : "ISS Bright Light Therapy - Mission Week 8",
        "description" : "Scheduled bright light exposure to stabilize circadian rhythm and improve sleep quality.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/psychological-countermeasure-activity"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/ISS-CBT-Session-Week12"
        },
        "name" : "ISS CBT Session - Mission Week 12",
        "description" : "Telemedicine cognitive behavioral therapy session addressing mid-mission mood decline.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/psychological-countermeasure-activity"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISS-CognitiveReadiness-PostAnomaly"
        },
        "name" : "ISS Cognitive Readiness - Post-Anomaly",
        "description" : "Cognitive readiness assessment following ammonia leak alarm (false positive).",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/behavioral-health-state"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/InternationalSpaceStationColumbus"
        },
        "name" : "ISS Columbus Laboratory",
        "description" : "International Space Station European laboratory module",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/ISS-CrewDebrief-PostAnomaly"
        },
        "name" : "ISS Crew Debrief - Post-Anomaly",
        "description" : "Structured crew debrief following ammonia leak false alarm to process stress and restore team cohesion.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/psychological-countermeasure-activity"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/iss-crewmember-type-vs"
        },
        "name" : "ISS Crewmember Types",
        "description" : "Value set for types of ISS crewmembers by agency.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISS-StressBurden-Day180"
        },
        "name" : "ISS Cumulative Stress Burden - Mission Day 180 (End of Mission)",
        "description" : "End-of-mission cumulative stress burden showing sustained elevation despite countermeasures.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/cumulative-stress-burden"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISS-StressBurden-Day90"
        },
        "name" : "ISS Cumulative Stress Burden - Mission Day 90",
        "description" : "Third-quarter phenomenon stress accumulation with breakdown by emotional, cognitive, and social domains.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/cumulative-stress-burden"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/InternationalSpaceStationCupola"
        },
        "name" : "ISS Cupola Module",
        "description" : "International Space Station Cupola observation module",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/InternationalSpaceStationDestiny"
        },
        "name" : "ISS Destiny Laboratory",
        "description" : "International Space Station US laboratory module",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CarePlan"
          }
        ],
        "reference" : {
          "reference" : "CarePlan/ISS-Emergency-Plan-001"
        },
        "name" : "ISS Emergency Contingency Plan",
        "description" : "ISS crew contingency plan covering depressurization, fire, and toxic atmosphere scenarios",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/emergency-care-plan"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISS-EVS-MinPerWeek-2025W23"
        },
        "name" : "ISS EVS Minutes per Week - Week 23 2025",
        "description" : "EVS minutes per week derived from ISS treadmill and ARED exercise sessions during Expedition 75, mission week 23.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-evs-minutes-per-week"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Encounter"
          }
        ],
        "reference" : {
          "reference" : "Encounter/ISS-Exp75-InFlight"
        },
        "name" : "ISS Expedition 75 In-Flight Period",
        "description" : "Encounter representing the in-flight period of ISS Expedition 75",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/ISS-GuidedMeditation-Daily"
        },
        "name" : "ISS Guided Meditation - Daily Practice",
        "description" : "Daily 15-minute guided meditation session for stress reduction and mood regulation.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/psychological-countermeasure-activity"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISS-IsolationFactor-CircadianDrift"
        },
        "name" : "ISS Isolation Factor - Circadian Drift",
        "description" : "Sleep-wake cycle misalignment due to shift work and 16 sunrises per day.",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISS-IsolationFactor-Confinement"
        },
        "name" : "ISS Isolation Factor - Confinement",
        "description" : "Assessment of confinement stress during prolonged mission.",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISS-IsolationFactor-InterpersonalFriction"
        },
        "name" : "ISS Isolation Factor - Interpersonal Friction",
        "description" : "Documented interpersonal tension between crew members during third quarter.",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/InternationalSpaceStationKibo"
        },
        "name" : "ISS Kibo Laboratory",
        "description" : "International Space Station Japanese laboratory module",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISS-MoodAssessment-Week12"
        },
        "name" : "ISS Mood Assessment - Mission Week 12",
        "description" : "Weekly mood and anxiety assessment with cortisol biomarker during mid-mission period.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/behavioral-health-state"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/SuitRedundancy-Assessment-001"
        },
        "name" : "ISS Suit Redundancy Assessment",
        "description" : "Quarterly redundancy assessment for ISS EVA suit inventory",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/suit-redundancy-assessment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/ISS-T2-Treadmill"
        },
        "name" : "ISS T2 Treadmill",
        "description" : "Treadmill 2 (T2) on the International Space Station with vibration isolation",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISS-T2-Run-Type-001"
        },
        "name" : "ISS T2 Treadmill Run - Activity Type",
        "description" : "Activity-based measure indicating the type of ISS T2 treadmill running.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-exercise-activity-measure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISS-T2-Run-Duration-001"
        },
        "name" : "ISS T2 Treadmill Run - Duration",
        "description" : "Activity-based measure capturing duration (minutes) of an ISS T2 treadmill session.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-exercise-activity-measure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISS-T2-Run-MeanHR-001"
        },
        "name" : "ISS T2 Treadmill Run - Mean Heart Rate",
        "description" : "Mean heart rate during an ISS treadmill session.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-exercise-activity-measure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/ISS-T2-Run-Group-001"
        },
        "name" : "ISS T2 Treadmill Session - Activity Group",
        "description" : "Panel Observation representing a single 30-minute ISS T2 treadmill session.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-exercise-activity-group"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/ISS-Exercise-Session-Proc-001"
        },
        "name" : "ISS T2 Treadmill Session - Procedure",
        "description" : "Procedure resource representing a single ISS T2 treadmill session linked to PA artifacts and the SpaceExerciseActivityGroup panel.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-exercise-session"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/InternationalSpaceStationUnity"
        },
        "name" : "ISS Unity Node",
        "description" : "International Space Station Unity connecting node",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/InternationalSpaceStationZvezda"
        },
        "name" : "ISS Zvezda Service Module",
        "description" : "International Space Station Russian service module with enhanced shielding",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/JamesWebbSpaceTelescope"
        },
        "name" : "James Webb Space Telescope Location",
        "description" : "James Webb Space Telescope at Sun-Earth L2",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/JAXASpaceBiomedicalResearch"
        },
        "name" : "JAXA Space Biomedical Research Office",
        "description" : "Japan Aerospace Exploration Agency medical research",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/joint-assessment-cs"
        },
        "name" : "Joint Assessment Code System",
        "description" : "Parameters for ultrasound-based joint health assessment",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/KSCMedicalFacility"
        },
        "name" : "Kennedy Space Center Medical Facility",
        "description" : "KSC astronaut medical support facility",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/LBNP-Chamber-001"
        },
        "name" : "LBNP Chamber Device",
        "description" : "Lower body negative pressure chamber with -50 mmHg capability for parabolic flight campaign",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/lbnp-countermeasure-system"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/lbnp-countermeasure-system"
        },
        "name" : "LBNP Countermeasure System",
        "description" : "Lower Body Negative Pressure device with configurable pressure range",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/lbnp-pressure-level"
        },
        "name" : "LBNP Pressure Level",
        "description" : "Applied lower body negative pressure level in mmHg (negative values: -10 to -50 mmHg)",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/LBNP-Session-Microgravity-001"
        },
        "name" : "LBNP Session at -30 mmHg During Microgravity",
        "description" : "LBNP procedure at -30 mmHg during microgravity phase of 87th ESA Parabolic Flight Campaign",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/lower-body-negative-pressure-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-007"
        },
        "name" : "Lemonade",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/lessons-learned"
        },
        "name" : "Lessons Learned",
        "description" : "Lessons learned and recommendations from emergency response",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationAirlock1"
        },
        "name" : "Location - Airlock1",
        "description" : "Airlock 1",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationArtemisSpaceCamp"
        },
        "name" : "Location - Artemis Space Camp",
        "description" : "Artemis space camp (Pending)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationBiosphere2"
        },
        "name" : "Location - Biosphere2",
        "description" : "Biosphere 2 ecology dome at University of Arizona",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationCrater0"
        },
        "name" : "Location - Crater",
        "description" : "Lunar crater with no known scientific or industrial uses.",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationCyberTruck"
        },
        "name" : "Location - Cyber Truck",
        "description" : "Tesla cyber truck",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationDragon"
        },
        "name" : "Location - Dragon Capsule",
        "description" : "Dragon capsule, part of the SpaceX Crew Dragon flight system.",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationLunarGateway"
        },
        "name" : "Location - Gateway",
        "description" : "Lunar Gateway - outpost and transfer station in lunar orbit.  (Pending)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationCrater3"
        },
        "name" : "Location - Habitat Crater",
        "description" : "Lunar micro-crater suitable for habitat construction.",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationCrater1"
        },
        "name" : "Location - Ice Crater",
        "description" : "Lunar crater containing ice",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationIcuBed"
        },
        "name" : "Location - ICU Bed",
        "description" : "Intensive Care Unit - Bed",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationIcuWard"
        },
        "name" : "Location - ICU Ward",
        "description" : "Intensive Care Unit - Ward",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationInternationalSpaceStation"
        },
        "name" : "Location - ISS",
        "description" : "International Space Station - football field sized orbital space station in low earth orbit (LEO)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/KennedySpaceCenter"
        },
        "name" : "Location - Kennedy Space Center",
        "description" : "Kennedy Space Center, Florida",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LabToOrbit"
        },
        "name" : "Location - Lab To Orbit",
        "description" : "Lab To Orbit - Colorado",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LegangePoint2"
        },
        "name" : "Location - Legrange Point 2",
        "description" : "Legrange Point 2",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationLunarTent1"
        },
        "name" : "Location - Lunar Tent 1",
        "description" : "Inflatable lunar tent with controlled atmosphere.",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationLunarVillage"
        },
        "name" : "Location - Lunar Village",
        "description" : "EU Lunar Village (Pending)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationLunarBuggy"
        },
        "name" : "Location - LunarBuggy",
        "description" : "Lunar buggy for the Artemis mission (GM / Lockheed Martin)",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationMirSpaceStation"
        },
        "name" : "Location - Mir",
        "description" : "Mir Space Station (Decomissioned)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationOrbitalReefSpaceStation"
        },
        "name" : "Location - Orbital Reef",
        "description" : "Orbital Reef Space Station",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationTaingong"
        },
        "name" : "Location - Palace in the Sky",
        "description" : "Palace in the Sky (Taingong)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationSoyez"
        },
        "name" : "Location - Soyez Capsule",
        "description" : "Soyez capsule, part of the Korolev Design Bureau lunar landing flight system.",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationSpaceLabSpaceStation"
        },
        "name" : "Location - Space Lab",
        "description" : "Space Lab (Decomissioned)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationSpaceGarage"
        },
        "name" : "Location - SpaceGarage1",
        "description" : "Space Garage",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LocationCrater2"
        },
        "name" : "Location - Telescope Crater",
        "description" : "Lunar crater suitable for a space telescope.",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/location-capabilities"
        },
        "name" : "Location Capabilities",
        "description" : "Specific capabilities and equipment available at location",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/location-capabilities-cs"
        },
        "name" : "Location Capabilities Code System",
        "description" : "Capabilities and services available at aerospace medicine locations",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/location-capabilities-vs"
        },
        "name" : "Location Capabilities Value Set",
        "description" : "Capabilities and services available at aerospace medicine locations",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/location-hierarchy"
        },
        "name" : "Location Hierarchy",
        "description" : "Hierarchical relationship between locations (parent/child)",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ActivityDefinition"
          }
        ],
        "reference" : {
          "reference" : "ActivityDefinition/BFRT-Protocol-LowLoad-001"
        },
        "name" : "Low-Load BFRT Protocol",
        "description" : "Prescribed low-load BFRT protocol for lower extremity countermeasures",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/bfrt-activity-definition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/BFRT-LowerBody-Session-001"
        },
        "name" : "Lower Body BFRT Session",
        "description" : "Lower-body BFRT session at 30% 1RM with 150 mmHg thigh occlusion pressure (~70% LOP)",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/bfrt-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/lower-body-negative-pressure-procedure"
        },
        "name" : "Lower Body Negative Pressure Procedure",
        "description" : "LBNP session applying sub-atmospheric pressure to the lower body as a countermeasure for cephalad fluid shift",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/lunar-coordinates"
        },
        "name" : "Lunar Coordinates",
        "description" : "Selenographic latitude and longitude for lunar surface locations",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/Gateway-HALO-Module"
        },
        "name" : "Lunar Gateway HALO Module",
        "description" : "Habitation and Logistics Outpost module of Lunar Gateway in NRHO",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/habitat-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LunarGatewayHALO"
        },
        "name" : "Lunar Gateway HALO Module",
        "description" : "Lunar Gateway Habitation and Logistics Outpost",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LunarGatewayPPE"
        },
        "name" : "Lunar Gateway Power and Propulsion Element",
        "description" : "Lunar Gateway Power and Propulsion Element",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/LunarSouthPoleBases"
        },
        "name" : "Lunar South Pole Base",
        "description" : "Permanent lunar base near the South Pole",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/Telemedicine-LunarTerminal-001"
        },
        "name" : "Lunar Telemedicine Terminal",
        "description" : "Integrated telemedicine terminal for Artemis lunar surface operations",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/telemedicine-device"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-021"
        },
        "name" : "Macaroni & cheese",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/macronutrient-metrics-vs"
        },
        "name" : "Macronutrient Metrics",
        "description" : "Measurement types for macronutrient tracking",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/macronutrient-metrics-cs"
        },
        "name" : "Macronutrient Metrics",
        "description" : "Measurement types for macronutrient tracking",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/Malapert-Massif-Landing-Site"
        },
        "name" : "Malapert Massif Landing Site",
        "description" : "Artemis IV landing site at Malapert Massif, lunar south pole region",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/habitat-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-016"
        },
        "name" : "Mango salad",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-003"
        },
        "name" : "Mango-peach smoothie",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-027"
        },
        "name" : "Maple syrup",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/MarsAscentVehicle"
        },
        "name" : "Mars Ascent Vehicle",
        "description" : "Mars surface to orbit transport",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-vehicle"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/MarsBaseAlpha"
        },
        "name" : "Mars Base Alpha",
        "description" : "First permanent Mars surface base",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/mars-calendar-system-cs"
        },
        "name" : "Mars Calendar System Code System",
        "description" : "Civil calendar systems proposed for Mars. No Mars calendar is official; this code system names the ones this guide can carry so that others can be added without changing clinical resources.",
        "exampleBoolean" : false,
        "groupingId" : "Timekeeping"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/mars-calendar-system-vs"
        },
        "name" : "Mars Calendar System Value Set",
        "description" : "Mars civil calendar systems",
        "exampleBoolean" : false,
        "groupingId" : "Timekeeping"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Patient"
          }
        ],
        "reference" : {
          "reference" : "Patient/MarsCrewMember1"
        },
        "name" : "Mars Crew Member - Commander Chen",
        "description" : "Example Mars crew member (Commander Sarah Chen) with baseline health data",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/astronaut"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Patient"
          }
        ],
        "reference" : {
          "reference" : "Patient/MarsCrewMember2"
        },
        "name" : "Mars Crew Member - Mission Specialist Okafor",
        "description" : "Example Mars crew member (Mission Specialist Daniel Okafor), geologist and subject of the autonomous appendectomy encounter",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/astronaut"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mars-crew-member"
        },
        "name" : "Mars Crew Member Profile",
        "description" : "Patient profile for Mars crew with extensions for radiation career dose, flight certification, and baseline health metrics",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Encounter"
          }
        ],
        "reference" : {
          "reference" : "Encounter/MarsDirectMission2040"
        },
        "name" : "Mars Direct Mission 2040",
        "description" : "Entire Mars Direct mission encounter (launch to splashdown)",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "PlanDefinition"
          }
        ],
        "reference" : {
          "reference" : "PlanDefinition/MarsDirectMissionPlan2040"
        },
        "name" : "Mars Direct Mission Plan 2040",
        "description" : "Complete mission timeline for Mars Direct architecture mission",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mission-timeline-plan"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/MarsEVA-Sol147"
        },
        "name" : "Mars EVA - Sol 147",
        "description" : "Surface EVA to collect geological samples at crater rim, duration 6.5 hours",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mars-eva-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mars-eva-procedure"
        },
        "name" : "Mars Extravehicular Activity Procedure",
        "description" : "Record of Mars surface EVA with duration, location, participants, suit device, metabolic data, and dust exposure",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "RiskAssessment"
          }
        ],
        "reference" : {
          "reference" : "RiskAssessment/ContaminationRisk-MarsLander-001"
        },
        "name" : "Mars Lander Contamination Risk",
        "description" : "Forward contamination risk assessment for Mars lander mission",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/microbial-contamination-risk"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/mars-landing-sites-vs"
        },
        "name" : "Mars Landing Sites",
        "description" : "Candidate landing sites for human Mars missions",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/mars-landing-sites-cs"
        },
        "name" : "Mars Landing Sites (Candidate)",
        "description" : "Candidate landing sites for human Mars missions with areographic coordinates and site characteristics",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/mars-certified-devices-vs"
        },
        "name" : "Mars Mission Devices - Certified",
        "description" : "Flight-qualified hardware for Mars missions",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/mars-certified-devices-cs"
        },
        "name" : "Mars Mission Devices - Certified",
        "description" : "Flight-qualified hardware and systems operational or used in Mars mission planning (ISS heritage, Orion, etc.)",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/mars-prototype-devices-vs"
        },
        "name" : "Mars Mission Devices - Prototype",
        "description" : "Developmental and test hardware for Mars missions",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/mars-prototype-devices-cs"
        },
        "name" : "Mars Mission Devices - Prototype",
        "description" : "Developmental or conceptual hardware for Mars missions (prototypes, test articles, planned systems)",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/mars-missions-vs"
        },
        "name" : "Mars Missions",
        "description" : "All Mars missions (robotic and human, completed and planned)",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/mars-missions-cs"
        },
        "name" : "Mars Missions",
        "description" : "NASA and international missions to Mars (robotic and conceptual human missions)",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mars-radiation-risk-assessment"
        },
        "name" : "Mars Radiation Risk Assessment",
        "description" : "Radiation exposure risk assessment for long-duration deep space missions",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "SearchParameter"
          }
        ],
        "reference" : {
          "reference" : "SearchParameter/mars-msd"
        },
        "name" : "Mars Sol Date search parameter",
        "description" : "Search by the Mars Sol Date carried in the Mars Time Coordinate extension on the resource's clinical time (the start, for a period). Ordered comparisons select a range of sols, for example mars-msd=ge59612&mars-msd=lt59613.",
        "exampleBoolean" : false,
        "groupingId" : "Timekeeping"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/MarsHabitat-Jezero"
        },
        "name" : "Mars Surface Habitat - Jezero Crater",
        "description" : "Pressurized habitat module at Jezero Crater landing site",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mars-time-coordinate"
        },
        "name" : "Mars Time Coordinate",
        "description" : "The Mars Sol Date of the instant recorded in the FHIR dateTime or instant that carries this extension, with an optional clock readout. An alternate representation of the same physical instant; it never replaces the native FHIR value. Clock readouts are derived from marsSolDate and are for display only.",
        "exampleBoolean" : false,
        "groupingId" : "Timekeeping"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/mars-time-scale-vs"
        },
        "name" : "Mars Time Scale Value Set",
        "description" : "Time-of-sol readouts in which a Mars time coordinate can be displayed",
        "exampleBoolean" : false,
        "groupingId" : "Timekeeping"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/MarsTransitVehicle"
        },
        "name" : "Mars Transit Vehicle",
        "description" : "Deep space transport for Mars missions",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-vehicle"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mce-calendar-date"
        },
        "name" : "Martian Common Era Calendar Date",
        "description" : "Martian Common Era (MCE) civil date of the sol, at the Mars prime meridian, that contains the instant recorded in the FHIR dateTime or instant carrying this extension. A calendar projection for people: MCE is unofficial, the date names a sol and not an instant, and the native FHIR value and the Mars Time Coordinate establish the instant.",
        "exampleBoolean" : false,
        "groupingId" : "Timekeeping"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/maximum-depth-reached"
        },
        "name" : "Maximum Depth Reached",
        "description" : "Maximum depth reached during the dive requiring decompression",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/maximum-pressure"
        },
        "name" : "Maximum Operating Pressure",
        "description" : "Maximum pressure the chamber can safely operate at, or maximum pressure reached during a hyperbaric treatment",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/maximum-depth"
        },
        "name" : "Maximum Training Depth",
        "description" : "Maximum depth reached during training session",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/MayoAerospaceMedicine"
        },
        "name" : "Mayo Clinic Aerospace Medicine",
        "description" : "Mayo Clinic aerospace medicine and altitude research",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/mce-weekday-cs"
        },
        "name" : "MCE Weekday Code System",
        "description" : "Days of the continuous seven-sol week of the Martian Common Era calendar. The cycle is not reset at year boundaries; 1/1/1 MCE is a Sunday.",
        "exampleBoolean" : false,
        "groupingId" : "Timekeeping"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/mce-weekday-vs"
        },
        "name" : "MCE Weekday Value Set",
        "description" : "Days of the Martian Common Era week",
        "exampleBoolean" : false,
        "groupingId" : "Timekeeping"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB110OphthalmologicExamQuestionnaire"
        },
        "name" : "MEDB 1.10 Ophthalmologic Examination",
        "description" : "NASA Medical Requirements Integration Document for ophthalmologic examination. Captures comprehensive eye examination data for monitoring Spaceflight Associated Neuro-ocular Syndrome (SANS).",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB111BodyCompositionQuestionnaire"
        },
        "name" : "MEDB 1.11 Body Composition/DEXA",
        "description" : "NASA Medical Requirements Integration Document for body composition assessment using DEXA.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB114BodyMassQuestionnaire"
        },
        "name" : "MEDB 1.14 Body Mass Measurement",
        "description" : "NASA Medical Requirements Integration Document for body mass measurement tracking.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB16RestingECGQuestionnaire"
        },
        "name" : "MEDB 1.6 Resting ECG",
        "description" : "NASA Medical Requirements Integration Document for resting 12-lead ECG assessment. Captures pre- and postflight ECG recordings for cardiovascular evaluation of long-duration flight crew members.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB18AudiometryQuestionnaire"
        },
        "name" : "MEDB 1.8 Audiometry",
        "description" : "NASA Medical Requirements Integration Document for audiometric assessment. Captures pre- and postflight hearing threshold data to monitor crew hearing status.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB19DentalExamQuestionnaire"
        },
        "name" : "MEDB 1.9 Dental Examination",
        "description" : "NASA Medical Requirements Integration Document for dental examination. Captures comprehensive dental assessment data for spaceflight crew members.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB21RoutineLabPanelQuestionnaire"
        },
        "name" : "MEDB 2.1 Routine Laboratory Panel",
        "description" : "NASA Medical Requirements Integration Document for routine laboratory panel. Captures comprehensive blood chemistry, hematology, and urinalysis data for spaceflight crew members.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB22MRSAScreeningQuestionnaire"
        },
        "name" : "MEDB 2.2 MRSA Screening",
        "description" : "NASA Medical Requirements Integration Document for MRSA screening. Screens crew members for Methicillin-resistant Staphylococcus aureus colonization prior to spaceflight.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB23TBTestingQuestionnaire"
        },
        "name" : "MEDB 2.3 Tuberculosis Testing",
        "description" : "NASA Medical Requirements Integration Document for tuberculosis screening. Screens crew members for TB infection prior to spaceflight.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB24HpyloriScreeningQuestionnaire"
        },
        "name" : "MEDB 2.4 H. pylori Screening",
        "description" : "NASA Medical Requirements Integration Document for Helicobacter pylori screening. Screens crew members for H. pylori infection prior to long-duration spaceflight.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB31RadiationMonitoringQuestionnaire"
        },
        "name" : "MEDB 3.1 Radiation Monitoring/Crew Personal Dosimetry",
        "description" : "NASA Medical Requirements Integration Document for radiation monitoring and crew personal dosimetry. Captures crew radiation exposure data for occupational exposure documentation and health risk assessment.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB51AerobicFitnessQuestionnaire"
        },
        "name" : "MEDB 5.1 Aerobic Fitness Assessment",
        "description" : "NASA Medical Requirements Integration Document for aerobic fitness assessment. Captures VO2max and related cardiovascular fitness data for spaceflight crew members.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB52StrengthAssessmentQuestionnaire"
        },
        "name" : "MEDB 5.2 Strength Assessment",
        "description" : "NASA Medical Requirements Integration Document for muscle strength assessment. Captures isokinetic and isometric strength data for spaceflight crew members.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB53ExercisePrescriptionQuestionnaire"
        },
        "name" : "MEDB 5.3 Exercise Prescription",
        "description" : "NASA Medical Requirements Integration Document for exercise prescription. Documents in-flight exercise countermeasures protocol and adherence.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB61EVAMedicalRequirementsQuestionnaire"
        },
        "name" : "MEDB 6.1 EVA Medical Requirements",
        "description" : "NASA Medical Requirements Integration Document for EVA medical requirements. Documents medical clearance, prebreathe protocol, and health monitoring for extravehicular activities.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB71PsychStatusQuestionnaire"
        },
        "name" : "MEDB 7.1 Preflight Psychiatric/Psychological Status Check",
        "description" : "NASA Medical Requirements Integration Document for preflight behavioral health assessment. Captures psychiatric/psychological assessment of behavioral readiness for flight and review of psychological services.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB74CrewDynamicsQuestionnaire"
        },
        "name" : "MEDB 7.4 Crew Dynamics Assessment",
        "description" : "NASA Medical Requirements Integration Document for crew dynamics assessment. Evaluates crew cohesion, interpersonal relationships, team functioning, and conflict management throughout mission phases.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MEDB75FamilySupportQuestionnaire"
        },
        "name" : "MEDB 7.5 Family Support Evaluation",
        "description" : "NASA Medical Requirements Integration Document for family support evaluation. Assesses family support systems, identifies needs, and coordinates support services throughout mission phases.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/medical-intervention"
        },
        "name" : "Medical Intervention",
        "description" : "Medical interventions provided during emergency response",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/metabolic-risk-summary"
        },
        "name" : "Metabolic Risk Summary",
        "description" : "Evaluates risk from prolonged caloric deficits and metabolic stress",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/Metabolomics-Observation-001"
        },
        "name" : "Metabolomics Observation",
        "description" : "Untargeted metabolomics analysis of dried blood spot from ISS crew member",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/multi-omics-observation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/microbial-contaminant-type-cs"
        },
        "name" : "Microbial Contaminant Type Code System",
        "description" : "Types of microbial contamination relevant to planetary protection",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/microbial-contaminant-type-vs"
        },
        "name" : "Microbial Contaminant Type Value Set",
        "description" : "Types of microbial contamination",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/microbial-contamination-condition"
        },
        "name" : "Microbial Contamination Condition",
        "description" : "Diagnosis of microbial contamination on spacecraft surfaces or equipment with planetary protection classification",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/microbial-contamination-risk"
        },
        "name" : "Microbial Contamination Risk",
        "description" : "Forward contamination risk prediction for planetary protection compliance",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/microbial-viability-assay"
        },
        "name" : "Microbial Viability Assay",
        "description" : "Microbial viability assay measuring colony-forming units or most probable number on spacecraft surfaces",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/microgravity-countermeasure-cs"
        },
        "name" : "Microgravity Countermeasure Code System",
        "description" : "Countermeasure interventions for microgravity-induced cardiovascular and fluid shift effects",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/microgravity-countermeasure-vs"
        },
        "name" : "Microgravity Countermeasure Value Set",
        "description" : "Countermeasure interventions for microgravity cardiovascular effects",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mission-context"
        },
        "name" : "Mission Context",
        "description" : "Links clinical observations and events to specific space missions",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/diagnostic-report-mission-context"
        },
        "name" : "Mission Context for Diagnostic Reports",
        "description" : "Links diagnostic reports to specific space missions",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mission-phase"
        },
        "name" : "Mission Phase",
        "description" : "Phase of the space mission during which the clinical event occurred",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/mission-phase-cs"
        },
        "name" : "Mission Phase Code System",
        "description" : "Phases of a space mission for temporal context of clinical observations",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ConceptMap"
          }
        ],
        "reference" : {
          "reference" : "ConceptMap/MissionPhaseToNASAMissionPhase"
        },
        "name" : "Mission Phase to NASA Mission Phase Timing",
        "description" : "Maps the clinical mission phases in MissionPhaseCS to the coarser NASA medical-requirements timing phases in NASAMissionPhaseCS. Pre-flight maps to preflight activity, all in-space phases map to inflight, and both post-flight phases map to postflight.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/mission-phase-vs"
        },
        "name" : "Mission Phase Value Set",
        "description" : "Phases of a space mission",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mission-plan"
        },
        "name" : "Mission Plan",
        "description" : "Artemis mission timeline with phases, events, constraints, and medical protocols",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-risk-assessment"
        },
        "name" : "Mission Risk Assessment",
        "description" : "Risk assessment for space missions, covering mission-level, oncologic, musculoskeletal and other spaceflight risks.",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mission-sol"
        },
        "name" : "Mission Sol",
        "description" : "Ordinal Mars sol relative to a mission-defined epoch, such as landing. Sol 0 is the sol containing the anchor instant and the count increases at each local mean solar midnight at the mission site, unless the definition states another convention. Distinct from Flight Day (days since launch), from an MCE calendar date and from the Mars Sol Date.",
        "exampleBoolean" : false,
        "groupingId" : "Timekeeping"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "SearchParameter"
          }
        ],
        "reference" : {
          "reference" : "SearchParameter/mission-sol"
        },
        "name" : "Mission Sol search parameter",
        "description" : "Search by the mission sol number carried in the Mission Sol extension. Sol numbers are only comparable within one mission, so combine this parameter with a mission or patient filter.",
        "exampleBoolean" : false,
        "groupingId" : "Timekeeping"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mission-timeline-plan"
        },
        "name" : "Mission Timeline Plan",
        "description" : "Mars mission timeline with phases, events, EVA schedules, and medical protocols",
        "exampleBoolean" : false,
        "groupingId" : "MissionsMars"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MR008LMedicalHardwareMaintenanceQuestionnaire"
        },
        "name" : "MR008L Medical Hardware Maintenance",
        "description" : "NASA Medical Requirements Integration Document for medical hardware maintenance. Tracks calibration schedules, preventive maintenance, and equipment functionality verification.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MR022SAirQualityQuestionnaire"
        },
        "name" : "MR022S Air Quality Monitoring",
        "description" : "NASA Medical Requirements Integration Document for atmospheric monitoring. Tracks air quality parameters to ensure crew health and safety.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MR026LReconditioningQuestionnaire"
        },
        "name" : "MR026L Reconditioning Assessment",
        "description" : "NASA Medical Requirements Integration Document for postflight reconditioning. Tracks crew recovery and rehabilitation progress after long-duration spaceflight.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MR032LTelemedicineSetupQuestionnaire"
        },
        "name" : "MR032L Telemedicine Setup",
        "description" : "NASA Medical Requirements Integration Document for telemedicine setup and operations. Configures communication links, verifies equipment, and ensures readiness for remote medical support.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MR036LMedicalKitInventoryQuestionnaire"
        },
        "name" : "MR036L Medical Kit Inventory",
        "description" : "NASA Medical Requirements Integration Document for medical kit inventory management. Tracks medical supplies, equipment status, and expiration dates aboard ISS.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MR050LPharmaceuticalManagementQuestionnaire"
        },
        "name" : "MR050L Pharmaceutical Management",
        "description" : "NASA Medical Requirements Integration Document for pharmaceutical management aboard ISS. Tracks medication inventory, storage conditions, dispensing, and stability monitoring.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MR051LWaterQualityQuestionnaire"
        },
        "name" : "MR051L Water Quality Assessment",
        "description" : "NASA Medical Requirements Integration Document for water quality monitoring. Tracks potable and technical water quality parameters aboard the International Space Station.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MR054LMicrobialMonitoringQuestionnaire"
        },
        "name" : "MR054L Microbial Monitoring",
        "description" : "NASA Medical Requirements Integration Document for microbial monitoring. Tracks microbial populations in air, water, and surfaces aboard ISS.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MR087SEVAPrebreathQuestionnaire"
        },
        "name" : "MR087S EVA Prebreathe Protocol",
        "description" : "NASA Medical Requirements Integration Document for EVA prebreathe protocol. Tracks oxygen prebreathe procedures to prevent decompression sickness.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MR092LSPEProtocolQuestionnaire"
        },
        "name" : "MR092L Solar Particle Event Protocol",
        "description" : "NASA Medical Requirements Integration Document for Solar Particle Event protocol. Monitors SPE alerts, coordinates crew protective actions, and tracks exposure during events.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/MR093LRadiationContingencyQuestionnaire"
        },
        "name" : "MR093L Radiation Contingency",
        "description" : "NASA Medical Requirements Integration Document for radiation contingency events. Documents unexpected radiation events, crew response, and medical assessment.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mrid-discipline"
        },
        "name" : "MRID Discipline",
        "description" : "The medical discipline category for the medical requirement",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mrid-document-number"
        },
        "name" : "MRID Document Number",
        "description" : "The official MRID document identifier (e.g., MEDB 3.1, MR004L, MR005S)",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mrid-flight-duration"
        },
        "name" : "MRID Flight Duration Requirement",
        "description" : "Indicates the flight duration requirements for this medical requirement (e.g., 'All flights', '>= 30 days', '>= 180 days')",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mrid-frequency"
        },
        "name" : "MRID Frequency",
        "description" : "How often this medical requirement applies (e.g., 'Every ISS Increment', 'Annual', 'Per mission')",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mrid-launch-context"
        },
        "name" : "MRID Launch Context",
        "description" : "Context for pre-populating the questionnaire with astronaut/patient reference. Compatible with SDC launchContext pattern.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/mrid-launch-context-name-vs"
        },
        "name" : "MRID Launch Context Name",
        "description" : "Names for launch context variables in MRID questionnaires",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/mrid-launch-context-name-cs"
        },
        "name" : "MRID Launch Context Name CodeSystem",
        "description" : "Names for launch context variables",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/mrid-launch-context-type-vs"
        },
        "name" : "MRID Launch Context Type",
        "description" : "FHIR resource types for launch context in MRID questionnaires",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/mrid-launch-context-type-cs"
        },
        "name" : "MRID Launch Context Type CodeSystem",
        "description" : "FHIR resource types for launch context",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mrid-questionnaire"
        },
        "name" : "MRID Questionnaire Profile",
        "description" : "Profile for NASA Medical Requirements Integration Document (MRID) questionnaires.\nThis profile standardizes the structure and metadata for MEDB (Medical Evaluation\nDocuments, Volume B) and MR (Medical Requirements) documents translated to FHIR\nQuestionnaire resources for structured data capture.\n\nAll MRID questionnaires follow a standard structure with groups for:\n- Medical Requirements Overview (MRID metadata)\n- Preflight Training\n- Preflight Activities\n- In-Flight Activities\n- Postflight Activities\n- Data Delivery\n- Domain-Specific Results (e.g., radiation doses, ECG findings)\n- Postflight Debrief\n\nThe profile supports SDC-compatible extensions for:\n- Launch context (astronaut/patient reference)\n- Observation extraction from QuestionnaireResponse",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/mrid-sponsor"
        },
        "name" : "MRID Sponsor",
        "description" : "The NASA organizational sponsor responsible for the medical requirement",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/multi-omics-observation"
        },
        "name" : "Multi-Omics Observation",
        "description" : "Multi-omics analysis observation from astronaut molecular profiling",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/NASAAmesResearchCenter"
        },
        "name" : "NASA Ames Research Center",
        "description" : "NASA Ames centrifuge and spatial disorientation research",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-cardiovascular-equipment-vs"
        },
        "name" : "NASA Cardiovascular Assessment Equipment",
        "description" : "Value set for cardiovascular assessment hardware.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-exercise-equipment-vs"
        },
        "name" : "NASA Exercise Equipment",
        "description" : "Value set for exercise and fitness assessment hardware.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/HERAAnalogMissionApplication"
        },
        "name" : "NASA HERA Analog Mission Application",
        "description" : "Application for the Human Exploration Research Analog (HERA) mission at NASA Johnson Space Center",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/NASAHyperbaricFacility"
        },
        "name" : "NASA Hyperbaric Facility",
        "description" : "NASA's hyperbaric chamber for diving medicine and space analog training",
        "exampleBoolean" : false
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-data-archive-vs"
        },
        "name" : "NASA Medical Data Archive Systems",
        "description" : "Value set for data archive and delivery systems.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/nasa-data-archive-cs"
        },
        "name" : "NASA Medical Data Archive Systems",
        "description" : "Data archive and delivery systems for NASA medical data.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-medical-facility-vs"
        },
        "name" : "NASA Medical Facilities",
        "description" : "Value set for medical testing facility locations.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/nasa-medical-facility-cs"
        },
        "name" : "NASA Medical Facility Locations",
        "description" : "Medical testing facility locations for NASA medical requirements.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-medical-hardware-vs"
        },
        "name" : "NASA Medical Hardware",
        "description" : "Complete value set for all NASA medical hardware.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/nasa-medical-hardware-cs"
        },
        "name" : "NASA Medical Hardware",
        "description" : "Medical equipment and hardware used in NASA medical requirements.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-medical-roles-vs"
        },
        "name" : "NASA Medical Personnel Roles",
        "description" : "Value set for medical personnel roles.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/nasa-medical-roles-cs"
        },
        "name" : "NASA Medical Personnel Roles",
        "description" : "Personnel roles involved in NASA medical requirements.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/nasa-mission-phase-cs"
        },
        "name" : "NASA Mission Phase Timing",
        "description" : "Mission phases and timing codes for medical requirements scheduling.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-mission-phase-vs"
        },
        "name" : "NASA Mission Phases",
        "description" : "Value set for mission phase timing.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-mrid-discipline-vs"
        },
        "name" : "NASA MRID Medical Disciplines",
        "description" : "Value set for NASA MRID medical disciplines.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/nasa-mrid-discipline-cs"
        },
        "name" : "NASA MRID Medical Disciplines",
        "description" : "Medical disciplines categorizing NASA Medical Requirements Integration Documents.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-mrid-sponsor-vs"
        },
        "name" : "NASA MRID Sponsor Organizations",
        "description" : "Value set for NASA MRID sponsor organizations.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/nasa-mrid-sponsor-cs"
        },
        "name" : "NASA MRID Sponsor Organizations",
        "description" : "Organizations that sponsor medical requirements within NASA's Medical Requirements Integration Documents.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/NASANeutralBuoyancyLaboratory"
        },
        "name" : "NASA Neutral Buoyancy Laboratory",
        "description" : "NASA's Neutral Buoyancy Laboratory at Johnson Space Center, Houston, Texas",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/neutral-buoyancy-facility"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-postflight-offset-vs"
        },
        "name" : "NASA Postflight Schedule Offsets",
        "description" : "Value set for R-plus postflight schedule offsets.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-preflight-offset-vs"
        },
        "name" : "NASA Preflight Schedule Offsets",
        "description" : "Value set for L-minus preflight schedule offsets.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-radiation-equipment-vs"
        },
        "name" : "NASA Radiation Monitoring Equipment",
        "description" : "Value set for radiation monitoring hardware.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/nasa-schedule-offset-cs"
        },
        "name" : "NASA Schedule Offset Notation",
        "description" : "L-minus and R-plus notation codes for mission timeline scheduling.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-schedule-offset-vs"
        },
        "name" : "NASA Schedule Offsets",
        "description" : "Complete value set for all mission schedule offsets.",
        "exampleBoolean" : false,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/nasa-standard-measures-cs"
        },
        "name" : "NASA Spaceflight Standard Measures Code System",
        "description" : "Standardized assessments from the NASA Spaceflight Standard Measures program",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/standard-measures-observation"
        },
        "name" : "NASA Standard Measures Observation",
        "description" : "Standardized assessment from the NASA Spaceflight Standard Measures program for pre/in/post-flight comparison",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nasa-standard-measures-vs"
        },
        "name" : "NASA Standard Measures Value Set",
        "description" : "NASA Spaceflight Standard Measures assessments",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/NavalMedicalResearchUnit"
        },
        "name" : "Naval Medical Research Unit",
        "description" : "US Navy diving medicine and hyperbaric research facility",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/neutral-buoyancy-facility"
        },
        "name" : "Neutral Buoyancy Facility",
        "description" : "Facility for underwater astronaut training",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/NeutralBuoyancyFacilityEquipment"
        },
        "name" : "Neutral Buoyancy Facility Equipment",
        "description" : "Equipment used in neutral buoyancy training facility",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/diving-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/neutral-buoyancy-training-activities-vs"
        },
        "name" : "Neutral Buoyancy Training Activities",
        "description" : "Types of training activities conducted in neutral buoyancy environments",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/neutral-buoyancy-training-cs"
        },
        "name" : "Neutral Buoyancy Training Code System",
        "description" : "Specialized codes for neutral buoyancy training activities and assessments",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/neutral-buoyancy-session"
        },
        "name" : "Neutral Buoyancy Training Session",
        "description" : "Training session in a neutral buoyancy facility for EVA simulation, including communication systems, safety protocols, regulatory compliance and environmental conditions",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/nutrition-inventory-status-vs"
        },
        "name" : "Nutrition Inventory Status",
        "description" : "Status levels for nutrition inventory management",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/nutrition-inventory-status-cs"
        },
        "name" : "Nutrition Inventory Status",
        "description" : "Status levels for nutrition inventory management",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:logical"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/NutritionProduct"
        },
        "name" : "Nutrition Product (logical model)",
        "description" : "A product used for nutritional purposes. Logical model mirroring the FHIR R5 NutritionProduct resource so that R4 implementations can exchange space food-item catalogues with nutrition facts; instances carry resourceType NutritionProduct.",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/Observation.Environmental-1"
        },
        "name" : "Observation - Environmental",
        "description" : "Environmental monitoring status report",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/environmental-monitoring"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/Observation.Kepler.ECI.1"
        },
        "name" : "Observation - Orbital Elements (ECI)",
        "description" : "Example astrodynamics observation recording Keplerian orbital elements in the Earth-Centered Inertial (ECI) frame.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/astrodynamics-observation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/occlusion-pressure"
        },
        "name" : "Occlusion Pressure",
        "description" : "Applied limb occlusion pressure during blood flow restriction training",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/omics-risk-assessment"
        },
        "name" : "Omics Risk Assessment",
        "description" : "Personalized risk assessment derived from multi-omics molecular profiles",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/operational-status"
        },
        "name" : "Operational Status",
        "description" : "Current operational status of the facility",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/operational-status-cs"
        },
        "name" : "Operational Status Code System",
        "description" : "Operational status codes for facilities and vehicles",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/operational-status-vs"
        },
        "name" : "Operational Status Value Set",
        "description" : "Operational status codes for facilities and vehicles",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/AxiomSpace"
        },
        "name" : "Org - Axiom Space",
        "description" : "Organization - Axiom Space",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/CollinsAerospace"
        },
        "name" : "Org - Collins Aerospace",
        "description" : "Organization - Collins Aerospace",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/UsDepartmentOfCommerce"
        },
        "name" : "Org - Department of Commerce",
        "description" : "Organization - Department of Commerce",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/GlennResearchCenter"
        },
        "name" : "Org - Glenn Research Center",
        "description" : "Organization - Glenn Research Center",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/IlcDover"
        },
        "name" : "Org - ILC Dover",
        "description" : "Organization - ILC Dover",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/NASA"
        },
        "name" : "Org - NASA",
        "description" : "Organization - National Aeronautics and Space Administration",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/Oceaneering"
        },
        "name" : "Org - Oceaneering",
        "description" : "Organization - Oceaneering",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/UsOfficeOfSpaceCommerce"
        },
        "name" : "Org - Office of Space Commerce ",
        "description" : "Organization - Office of Space Commerce",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/PineParkEngineering"
        },
        "name" : "Org - Pine Park Engineering",
        "description" : "Organization - Pine Park Engineering",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/SieraSpace"
        },
        "name" : "Org - Sierra Space",
        "description" : "Organization - Sierra Space",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/SpaceForce"
        },
        "name" : "Org - Space Force",
        "description" : "Organization - US Space Force",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-org"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/StarHarborAcademy"
        },
        "name" : "Org - Star Harbor Academy",
        "description" : "Organization - Star Harbor Academy",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Organization"
          }
        ],
        "reference" : {
          "reference" : "Organization/TRISH"
        },
        "name" : "Org - TRISH",
        "description" : "Organization - Translational Research Institute for Space Health",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/organ-chip-type-cs"
        },
        "name" : "Organ-on-Chip Type Code System",
        "description" : "Types of organ-on-chip (microphysiological systems) used in the AVATAR investigation",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/organ-chip-type-vs"
        },
        "name" : "Organ-on-Chip Type Value Set",
        "description" : "Types of organ-on-chip devices",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/organ-dose-codes-vs"
        },
        "name" : "Organ-Specific Dose Codes",
        "description" : "Codes for organ-specific radiation dose measurements (bone marrow, lens of eye, skin, CNS, thyroid, gonads, lung, GI tract, whole body).",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/oxygen-concentration"
        },
        "name" : "Oxygen Concentration",
        "description" : "Oxygen concentration during treatment",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/oxygen-capability"
        },
        "name" : "Oxygen Delivery Capability",
        "description" : "Oxygen delivery capabilities of the chamber",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/parabolic-flight-exposure"
        },
        "name" : "Parabolic Flight Exposure",
        "description" : "Parabolic flight session providing brief microgravity exposure for research",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/parabolic-flight-phase-cs"
        },
        "name" : "Parabolic Flight Phase Code System",
        "description" : "Phases of a parabolic flight maneuver used in microgravity research",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/parabolic-flight-phase-vs"
        },
        "name" : "Parabolic Flight Phase Value Set",
        "description" : "Phases of a parabolic flight maneuver",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Patient"
          }
        ],
        "reference" : {
          "reference" : "Patient/sarek"
        },
        "name" : "Patient - Ambassador Sarek",
        "description" : "Patient - Ambassador Sarek",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/astronaut"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Patient"
          }
        ],
        "reference" : {
          "reference" : "Patient/janeway"
        },
        "name" : "Patient - Catherine Janeway",
        "description" : "Patient - Catherine Janeway",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/astronaut"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Patient"
          }
        ],
        "reference" : {
          "reference" : "Patient/kirk"
        },
        "name" : "Patient - James Kirk",
        "description" : "Patient - James Kirk",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/astronaut"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Patient"
          }
        ],
        "reference" : {
          "reference" : "Patient/redshirt1"
        },
        "name" : "Patient - Red Shirt 1",
        "description" : "Patient - Red Shirt 1",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/astronaut"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Patient"
          }
        ],
        "reference" : {
          "reference" : "Patient/redshirt2"
        },
        "name" : "Patient - Red Shirt 2",
        "description" : "Patient - Red Shirt 2",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/astronaut"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Patient"
          }
        ],
        "reference" : {
          "reference" : "Patient/space-construction-engineer-1"
        },
        "name" : "Patient - Space Construction 1",
        "description" : "Patient - Space Construction Engineer",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/astronaut"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Patient"
          }
        ],
        "reference" : {
          "reference" : "Patient/space-engineer-1"
        },
        "name" : "Patient - Space Engineer",
        "description" : "Patient - Space Engineer",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/astronaut"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Patient"
          }
        ],
        "reference" : {
          "reference" : "Patient/spaceminer1"
        },
        "name" : "Patient - Space Miner 1",
        "description" : "Patient - Space Miner",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/astronaut"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/patient-monitoring"
        },
        "name" : "Patient Monitoring",
        "description" : "Continuous patient monitoring during hyperbaric treatment",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/PatuxentRiverNavalAirStation"
        },
        "name" : "Patuxent River Naval Air Station",
        "description" : "US Navy Test Pilot School",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-029"
        },
        "name" : "Peanut butter",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/personalized-countermeasure-plan"
        },
        "name" : "Personalized Countermeasure Plan",
        "description" : "Individualized countermeasure plan informed by multi-omics data for spaceflight health optimization",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CarePlan"
          }
        ],
        "reference" : {
          "reference" : "CarePlan/PersonalizedPlan-001"
        },
        "name" : "Personalized Countermeasure Plan",
        "description" : "Individualized countermeasure plan based on metabolomics and genomics data",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/personalized-countermeasure-plan"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-009"
        },
        "name" : "Pineapple drink",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/planetary-protection-category"
        },
        "name" : "Planetary Protection Category",
        "description" : "COSPAR planetary protection category applicable to the procedure, device, or observation",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/planetary-protection-category-cs"
        },
        "name" : "Planetary Protection Category Code System",
        "description" : "COSPAR planetary protection categories for mission classification",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/planetary-protection-category-vs"
        },
        "name" : "Planetary Protection Category Value Set",
        "description" : "COSPAR planetary protection categories",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/ProcedureBoneDensitometry"
        },
        "name" : "Procedure - Bone Densitometry",
        "description" : "Bone densitometry scan",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/ProcedureCompression"
        },
        "name" : "Procedure - Compression",
        "description" : "Atmospheric compression of vehicle compartment",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/ProcedureDecompression"
        },
        "name" : "Procedure - Decompression",
        "description" : "Decompression of vehicle compartment",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/ProcedureEyeExam"
        },
        "name" : "Procedure - Eye Exam",
        "description" : "Eye exam",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/ProcedureHearingExam"
        },
        "name" : "Procedure - Hearing Exam",
        "description" : "Hearing exam",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Procedure"
          }
        ],
        "reference" : {
          "reference" : "Procedure/ProcedureUltrasound"
        },
        "name" : "Procedure - Ultrasound",
        "description" : "Ultrasound scan of the abdomen",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-procedure"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "MedicationAdministration"
          }
        ],
        "reference" : {
          "reference" : "MedicationAdministration/Promethazine-IM-Rescue"
        },
        "name" : "Promethazine IM Rescue Dose",
        "description" : "Intramuscular promethazine 25mg for acute SMS rescue on flight day 2",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/antiemetic-administration"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/psychological-countermeasure-activity"
        },
        "name" : "Psychological Countermeasure Activity",
        "description" : "Documentation of psychological countermeasure interventions for behavioral health in aerospace missions.",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/psychological-countermeasure-cs"
        },
        "name" : "Psychological Countermeasure Code System",
        "description" : "Codes for psychological countermeasure interventions in aerospace missions.",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-041"
        },
        "name" : "Pudding",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/pulmonary-function"
        },
        "name" : "Pulmonary Function Assessment",
        "description" : "Assessment of respiratory function for diving",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/BFRT-Quadriceps-CSA-001"
        },
        "name" : "Quadriceps CSA Outcome",
        "description" : "Quadriceps cross-sectional area measurement after 8 weeks of BFRT",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/bfrt-outcome-observation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/radiation-countermeasures"
        },
        "name" : "Radiation Countermeasures",
        "description" : "Protective measures taken during radiation exposure",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/radiation-countermeasures-vs"
        },
        "name" : "Radiation Countermeasures",
        "description" : "Protective measures against radiation",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/radiation-countermeasures-cs"
        },
        "name" : "Radiation Countermeasures Code System",
        "description" : "Protective measures against space radiation",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/radiation-detector"
        },
        "name" : "Radiation Detection Device",
        "description" : "Device profile for personal and area radiation monitors used in spaceflight, with detector-property slices.",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/radiation-detector-type-cs"
        },
        "name" : "Radiation Detector Type Code System",
        "description" : "Types of radiation detection equipment",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/radiation-dose-units-vs"
        },
        "name" : "Radiation Dose Units",
        "description" : "Units for radiation dose measurements",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "DiagnosticReport"
          }
        ],
        "reference" : {
          "reference" : "DiagnosticReport/space-radiation-summary-example"
        },
        "name" : "Radiation Exposure Summary, ISS Expedition 75 (example)",
        "description" : "Increment radiation summary prepared by the flight surgeon from the daily and cumulative dose observations.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-radiation-summary"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "RiskAssessment"
          }
        ],
        "reference" : {
          "reference" : "RiskAssessment/RadiationRisk-PostTransit"
        },
        "name" : "Radiation Risk Assessment - Post Outbound Transit",
        "description" : "Cancer risk assessment after 6-month outbound transit to Mars",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mars-radiation-risk-assessment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/radiation-shielding"
        },
        "name" : "Radiation Shielding",
        "description" : "Shielding mass and composition for habitat or vehicle",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/radioprotective-medication"
        },
        "name" : "Radioprotective Medication",
        "description" : "Radioprotective and antioxidant medications used as countermeasures against space radiation",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/radioprotective-administration"
        },
        "name" : "Radioprotective Medication Administration",
        "description" : "Administration of radioprotective medication during space missions, typically timed relative to radiation exposure",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/radioprotective-medication-cs"
        },
        "name" : "Radioprotective Medication Code System",
        "description" : "Radioprotective and antioxidant medications for space radiation countermeasures",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/radioprotective-medication-vs"
        },
        "name" : "Radioprotective Medication Value Set",
        "description" : "Radioprotective medications for spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Condition"
          }
        ],
        "reference" : {
          "reference" : "Condition/Emergency-RapidDepress-001"
        },
        "name" : "Rapid Depressurization Event",
        "description" : "Rapid depressurization event on ISS requiring emergency response",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-emergency-condition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/regulatory-compliance"
        },
        "name" : "Regulatory Compliance",
        "description" : "Regulatory standards compliance during training session",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/regulatory-compliance-assessment"
        },
        "name" : "Regulatory Compliance Assessment",
        "description" : "Assessment of compliance with diving and space medicine regulatory standards",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/regulatory-standards-vs"
        },
        "name" : "Regulatory Standards for Diving and Space Medicine",
        "description" : "Regulatory standards and compliance requirements",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/rehydration-requirement"
        },
        "name" : "Rehydration Requirement",
        "description" : "Amount of water required to prepare space food",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ServiceRequest"
          }
        ],
        "reference" : {
          "reference" : "ServiceRequest/Telemedicine-POCUS-Request-001"
        },
        "name" : "Remote-Guided POCUS Request",
        "description" : "Request for remote-guided point-of-care ultrasound from ISS CMO to ground radiologist",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/telemedicine-consult-request"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/rescue-procedures"
        },
        "name" : "Rescue Procedures Used",
        "description" : "Specific rescue procedures and techniques employed",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "RiskAssessment"
          }
        ],
        "reference" : {
          "reference" : "RiskAssessment/RiskAssessmentAtmosphere"
        },
        "name" : "Risk - Atmosphere",
        "description" : "Risk of flight running out of breathable atmosphere (hypoxia or hypercapnia).",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-risk-assessment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "RiskAssessment"
          }
        ],
        "reference" : {
          "reference" : "RiskAssessment/RiskAssessmentCalorieRestriction"
        },
        "name" : "Risk - Calorie Restriction",
        "description" : "Risk of sustained calorie restriction among crew or passengers.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-risk-assessment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "RiskAssessment"
          }
        ],
        "reference" : {
          "reference" : "RiskAssessment/RiskAssessmentCancer"
        },
        "name" : "Risk - Cancer",
        "description" : "Post-flight risk of radiation-induced cancer.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-risk-assessment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "RiskAssessment"
          }
        ],
        "reference" : {
          "reference" : "RiskAssessment/RiskAssessmentFlightRisk"
        },
        "name" : "Risk - Catastrophic Failure",
        "description" : "Risk of flight having a catastrophic engineering failure (e.g., vehicle explosion or loss of containment).",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-risk-assessment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "RiskAssessment"
          }
        ],
        "reference" : {
          "reference" : "RiskAssessment/RiskAssessmentContamination"
        },
        "name" : "Risk - Contamination",
        "description" : "Risk assessment of microbial contamination in spacecraft habitats.",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-risk-assessment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "RiskAssessment"
          }
        ],
        "reference" : {
          "reference" : "RiskAssessment/RiskAssessmentMission"
        },
        "name" : "Risk - Mission",
        "description" : "Overall mission risk assessment for a space mission",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-risk-assessment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/safety-protocols"
        },
        "name" : "Safety Protocols",
        "description" : "Safety protocols and procedures followed during training",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/safety-stop-compliance"
        },
        "name" : "Safety Stop Compliance",
        "description" : "Compliance with required safety stops during ascent",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/sans-assessment"
        },
        "name" : "SANS Assessment",
        "description" : "Spaceflight-Associated Neuro-ocular Syndrome assessment including OCT, OCT-A, and clinical findings",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/sans-assessment-cs"
        },
        "name" : "SANS Assessment Code System",
        "description" : "Parameters for Spaceflight-Associated Neuro-ocular Syndrome assessment",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/sans-assessment-vs"
        },
        "name" : "SANS Assessment Value Set",
        "description" : "SANS assessment parameters",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/ScubaDivingEquipment"
        },
        "name" : "SCUBA Diving Equipment",
        "description" : "Self-contained underwater breathing apparatus",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/diving-equipment"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/sex-specific-protocol"
        },
        "name" : "Sex-Specific Protocol",
        "description" : "Indicates sex-specific adaptations to the BFRT protocol based on known differences in vascular and musculoskeletal response",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/ShackletonCraterBase"
        },
        "name" : "Shackleton Crater Base",
        "description" : "Research station at Shackleton Crater rim",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/shelf-life-decay"
        },
        "name" : "Shelf Life Decay",
        "description" : "Degradation of nutritional value over time in space conditions",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/shielding-condition-vs"
        },
        "name" : "Shielding Condition",
        "description" : "Shielding conditions for radiation exposure observations",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/shielding-condition-cs"
        },
        "name" : "Shielding Condition",
        "description" : "Qualitative radiation shielding condition of the crew at the time of a radiation exposure measurement",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/shielding-mass"
        },
        "name" : "Shielding Mass",
        "description" : "Effective shielding mass in g/cm²",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/sleep-architecture-cs"
        },
        "name" : "Sleep Architecture Code System",
        "description" : "Sleep architecture parameters measured during spaceflight sleep studies",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/sleep-architecture-vs"
        },
        "name" : "Sleep Architecture Value Set",
        "description" : "Sleep architecture parameters",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CarePlan"
          }
        ],
        "reference" : {
          "reference" : "CarePlan/SMS-Prophylaxis-Protocol"
        },
        "name" : "SMS Prophylaxis Protocol",
        "description" : "Antiemetic care plan for SMS prophylaxis covering pre-flight through post-flight phases",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/antiemetic-care-plan"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/SoyuzMS"
        },
        "name" : "Soyuz MS Spacecraft",
        "description" : "Russian Soyuz MS crew vehicle",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-vehicle"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-adverse-event"
        },
        "name" : "Space Adverse Event",
        "description" : "Adverse events from medications or procedures during spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-adverse-event-cs"
        },
        "name" : "Space Adverse Event Code System",
        "description" : "Adverse events associated with antiemetic and countermeasure medications in spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-adverse-event-vs"
        },
        "name" : "Space Adverse Event Value Set",
        "description" : "Adverse events from spaceflight medications",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-anemia-cs"
        },
        "name" : "Space Anemia Code System",
        "description" : "Parameters for spaceflight-associated anemia assessment",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-anemia-vs"
        },
        "name" : "Space Anemia Value Set",
        "description" : "Spaceflight anemia assessment parameters",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-blood-product"
        },
        "name" : "Space Blood Product",
        "description" : "Blood products adapted for spaceflight including lyophilized RBCs and freeze-dried plasma",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-blood-product-cs"
        },
        "name" : "Space Blood Product Code System",
        "description" : "Blood products adapted for spaceflight and austere environment use",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-blood-product-vs"
        },
        "name" : "Space Blood Product Value Set",
        "description" : "Blood products for spaceflight use",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-body-temperature"
        },
        "name" : "Space Body Temperature Observation",
        "description" : "Body temperature measurement during spaceflight with method, circadian context, and environmental factors",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-cgm-device"
        },
        "name" : "Space CGM Device",
        "description" : "Continuous glucose monitoring device used during spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-cgm-observation"
        },
        "name" : "Space CGM Observation",
        "description" : "Continuous glucose monitoring observation during spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-cgm-summary"
        },
        "name" : "Space CGM Summary Report",
        "description" : "Summary report of CGM data over a reporting period during spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-ecg-observation"
        },
        "name" : "Space ECG Observation",
        "description" : "Electrocardiogram observation during spaceflight for cardiac arrhythmia monitoring",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-emergency-condition"
        },
        "name" : "Space Emergency Condition",
        "description" : "Diagnosis of an emergency situation during spaceflight requiring immediate response",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-emergency-type-cs"
        },
        "name" : "Space Emergency Type Code System",
        "description" : "Types of emergency situations during spaceflight operations",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-emergency-type-vs"
        },
        "name" : "Space Emergency Type Value Set",
        "description" : "Types of spaceflight emergency situations",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-exercise-activity-group"
        },
        "name" : "Space Exercise Activity Group",
        "description" : "Panel observation grouping related exercise measures for a single session (type, duration, intensity, HR)",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-exercise-activity-measure"
        },
        "name" : "Space Exercise Activity Measure",
        "description" : "Individual exercise measurement (duration, intensity, heart rate, power output) for space-based physical activity",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-exercise-modality-cs"
        },
        "name" : "Space Exercise Modality Code System",
        "description" : "Spaceflight-specific exercise modalities used in microgravity and partial gravity environments (e.g., ISS treadmill, ARED resistive training, artificial gravity).",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-exercise-modality-vs"
        },
        "name" : "Space Exercise Modality Value Set",
        "description" : "Permitted space exercise modalities, derived from the Space Exercise Modality Code System.",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-performance-metric-cs"
        },
        "name" : "Space Exercise Performance Metric Code System",
        "description" : "Key performance metrics for space-based exercise sessions (e.g., power output, VO2 surrogate, effective ground reaction force).",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-performance-metric-vs"
        },
        "name" : "Space Exercise Performance Metrics",
        "description" : "Performance metrics for space exercise (defined in SpacePerformanceMetricCS)",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-exercise-session"
        },
        "name" : "Space Exercise Session",
        "description" : "Procedural record of a space-based exercise event, linking prescriptions, goals, devices, and observations",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-evs-minutes-per-week"
        },
        "name" : "Space Exercise Vital Sign Minutes Per Week",
        "description" : "Weekly exercise volume derived from mission exercise sessions (EVS - Exercise Vital Sign)",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-condition"
        },
        "name" : "Space Health Condition",
        "description" : "Base profile for health conditions specific to the outer space environment.",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-procedure"
        },
        "name" : "Space Health Procedure",
        "description" : "Health procedures performed in the spaceflight environment. Constrains Procedure for use with astronaut and analog-crew records.",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-insurance-contract"
        },
        "name" : "Space Insurance Contract",
        "description" : "Draft base profile for specialized contract coverage for space travel.",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-insurance"
        },
        "name" : "Space Insurance Plan",
        "description" : "Draft base profile for space travel insurance plans.",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-joint-health-assessment"
        },
        "name" : "Space Joint Health Assessment",
        "description" : "Ultrasound-based joint health assessment during spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-molecular-sequence"
        },
        "name" : "Space Molecular Sequence",
        "description" : "Molecular sequence data from astronaut genomic, transcriptomic, or proteomic analysis",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-motion-sickness-cs"
        },
        "name" : "Space Motion Sickness Code System",
        "description" : "Types of motion sickness encountered in space travel and related vestibular disorders",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-motion-sickness-condition"
        },
        "name" : "Space Motion Sickness Condition",
        "description" : "Diagnosis and tracking of space motion sickness, terrestrial re-entry motion sickness, and related vestibular disorders",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Condition"
          }
        ],
        "reference" : {
          "reference" : "Condition/SMS-Episode-FD2"
        },
        "name" : "Space Motion Sickness Episode - Flight Day 2",
        "description" : "Moderate SMS episode on flight day 2 during Artemis IV mission",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-motion-sickness-condition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-motion-sickness-vs"
        },
        "name" : "Space Motion Sickness Value Set",
        "description" : "Types of motion sickness in spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-nutrition-intake"
        },
        "name" : "Space Nutrition Intake",
        "description" : "Documentation of actual daily intake and hydration events for space missions",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-nutrition-inventory-item"
        },
        "name" : "Space Nutrition Inventory Item",
        "description" : "Tracks food stores aboard spacecraft or planetary habitats",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-nutrition-product"
        },
        "name" : "Space Nutrition Product",
        "description" : "Space-rated food, supplements, and electrolytes with mission-specific properties",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-nutrition-type-cs"
        },
        "name" : "Space Nutrition Product Types",
        "description" : "Types of nutritional products used in space missions",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-nutrition-type-vs"
        },
        "name" : "Space Nutrition Types",
        "description" : "Types of nutritional products available in space missions",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-omics-type-cs"
        },
        "name" : "Space Omics Type Code System",
        "description" : "Multi-omics analysis types for astronaut molecular profiling",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-omics-type-vs"
        },
        "name" : "Space Omics Type Value Set",
        "description" : "Multi-omics analysis types",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-org"
        },
        "name" : "Space Organization",
        "description" : "Base profile for organizations involved with astronautics and space travel.",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-pocus-type-cs"
        },
        "name" : "Space POCUS Type Code System",
        "description" : "Point-of-care ultrasound examination types for austere spaceflight environments",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-pocus-type-vs"
        },
        "name" : "Space POCUS Type Value Set",
        "description" : "POCUS examination types",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-pocus"
        },
        "name" : "Space Point-of-Care Ultrasound (POCUS)",
        "description" : "Point-of-care ultrasound examination in austere spaceflight environments",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-procedure-cs"
        },
        "name" : "Space Procedure Code System",
        "description" : "Operational procedures performed in spaceflight that have no SNOMED CT equivalent",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-radiation-cs"
        },
        "name" : "Space Radiation Code System",
        "description" : "Measurement, dose-accumulation, organ-dose, detector-property and reporting concepts used by the space radiation profiles. Radiation types are in SpaceRadiationTypeCS; detector hardware types are in RadiationDetectorTypeCS.",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-radiation-dose-codes-vs"
        },
        "name" : "Space Radiation Dose Measurement Codes",
        "description" : "Codes for radiation dose measurements in space environments: LOINC total-dose and dose-rate codes plus source-specific dose codes from the Space Radiation Code System.",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-radiation-exposure"
        },
        "name" : "Space Radiation Exposure",
        "description" : "Radiation dose measurement for a crew member during a space mission, with mission context, radiation type, shielding and countermeasure extensions and detailed dosimetry components.",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-radiation-summary"
        },
        "name" : "Space Radiation Exposure Summary",
        "description" : "Diagnostic report summarizing a crew member's radiation exposure over a mission or reporting period.",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/radiation-type"
        },
        "name" : "Space Radiation Type",
        "description" : "Type of space radiation exposure",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-radiation-type-cs"
        },
        "name" : "Space Radiation Type Code System",
        "description" : "Types of radiation encountered in space environments",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-radiation-type-vs"
        },
        "name" : "Space Radiation Types",
        "description" : "Types of radiation encountered in space",
        "exampleBoolean" : false,
        "groupingId" : "Radiation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-sleep-study"
        },
        "name" : "Space Sleep Study Observation",
        "description" : "Sleep architecture observation during spaceflight including PSG and actigraphy-derived measures",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-specimen-collection"
        },
        "name" : "Space Specimen Collection",
        "description" : "Specimen collected during spaceflight using microgravity-adapted methods",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-specimen-type-cs"
        },
        "name" : "Space Specimen Type Code System",
        "description" : "Specimen types collected during spaceflight with microgravity-adapted methods",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-specimen-type-vs"
        },
        "name" : "Space Specimen Type Value Set",
        "description" : "Specimen types collected during spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/suit-configuration"
        },
        "name" : "Space Suit Configuration",
        "description" : "Configuration of space suit simulator used in training",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-surgical-procedure"
        },
        "name" : "Space Surgical Procedure",
        "description" : "Surgical procedure adapted for spaceflight austere environments, potentially using 3D-printed instruments",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-surgical-procedure-cs"
        },
        "name" : "Space Surgical Procedure Code System",
        "description" : "Surgical procedures adapted for spaceflight austere environments",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-surgical-procedure-vs"
        },
        "name" : "Space Surgical Procedure Value Set",
        "description" : "Surgical procedures for spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-transfusion-procedure"
        },
        "name" : "Space Transfusion Procedure",
        "description" : "Blood transfusion procedure adapted for spaceflight and austere environments",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-transfusion-procedure-cs"
        },
        "name" : "Space Transfusion Procedure Code System",
        "description" : "Transfusion procedures adapted for spaceflight and austere environments",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/space-transfusion-procedure-vs"
        },
        "name" : "Space Transfusion Procedure Value Set",
        "description" : "Transfusion procedures for spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-vehicle"
        },
        "name" : "Space Vehicle",
        "description" : "Base profile for vehicles that maintain controlled environments or life support systems (spacecraft, pressurized rovers, submarines, etc.).",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/space-visual-effects-cs"
        },
        "name" : "Space Visual Effects",
        "description" : "CodeSystem for space visual effects not found in SNOMED CT",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:logical"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/SpacecraftLifeSupportTelemetry"
        },
        "name" : "Spacecraft Life Support Telemetry",
        "description" : "A logical model representing Environmental Control and Life Support Systems (ECLSS) parameters monitored in spacecraft habitat modules.",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/spaceflight-anemia-panel"
        },
        "name" : "Spaceflight Anemia Panel",
        "description" : "Panel of hematological markers for spaceflight-associated anemia assessment",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/spaceflight-specimen"
        },
        "name" : "Spaceflight Specimen",
        "description" : "Biological specimen collected during spaceflight using microgravity-adapted methods",
        "exampleBoolean" : false,
        "groupingId" : "MissionsArtemis"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/VirginGalacticSpaceport"
        },
        "name" : "Spaceport America",
        "description" : "Virgin Galactic commercial spaceport",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/SpaceXHawthorneFactory"
        },
        "name" : "SpaceX Hawthorne Factory",
        "description" : "SpaceX manufacturing and mission control facility",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/SpaceXBocaChica"
        },
        "name" : "SpaceX Starbase",
        "description" : "SpaceX Starship development and launch facility",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-020"
        },
        "name" : "Spicy green beans",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-032"
        },
        "name" : "Spicy mustard",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/Standard-Measures-Grip-PreFlight"
        },
        "name" : "Standard Measures Grip Strength - Pre-flight",
        "description" : "NASA Standard Measures grip strength assessment at L-30 days",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/standard-measures-observation"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/Starship-HLS-Artemis-IV"
        },
        "name" : "Starship HLS for Artemis IV",
        "description" : "SpaceX Starship Human Landing System variant for Artemis IV lunar landing",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/sterilization-method-cs"
        },
        "name" : "Sterilization Method Code System",
        "description" : "Sterilization methods for planetary protection bioburden reduction",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/sterilization-method-vs"
        },
        "name" : "Sterilization Method Value Set",
        "description" : "Sterilization methods for planetary protection",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/sterilization-procedure"
        },
        "name" : "Sterilization Procedure",
        "description" : "Sterilization procedure for planetary protection bioburden reduction (UV, DHMR, VHP, etc.)",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Encounter"
          }
        ],
        "reference" : {
          "reference" : "Encounter/Telemedicine-StoreForward-001"
        },
        "name" : "Store-and-Forward Telemedicine Encounter",
        "description" : "Store-and-forward dermatology consultation from ISS to ground",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/telemedicine-encounter"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-006"
        },
        "name" : "Strawberry breakfast drink",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-033"
        },
        "name" : "Strawberry jam",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/stress-countermeasures-vs"
        },
        "name" : "Stress Countermeasures Value Set",
        "description" : "Standardized set of psychological countermeasures used to mitigate stress and support mental health.",
        "exampleBoolean" : false,
        "groupingId" : "MentalNeuro"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/suit-operational-state"
        },
        "name" : "Suit Operational State",
        "description" : "Current operational configuration state of an EVA suit",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/suit-provisioning-status-cs"
        },
        "name" : "Suit Provisioning Status Code System",
        "description" : "Provisioning and logistics status of EVA suit assets",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/suit-provisioning-status-vs"
        },
        "name" : "Suit Provisioning Status Value Set",
        "description" : "Suit provisioning and logistics status",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/suit-redundancy-assessment"
        },
        "name" : "Suit Redundancy Assessment",
        "description" : "Assessment of EVA suit redundancy status, consumables remaining, and maintenance schedule",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/SunEarthL1Station"
        },
        "name" : "Sun-Earth L1 Observatory",
        "description" : "Space weather monitoring station at L1",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-location"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/MicrobialAssay-SurfaceSwab-001"
        },
        "name" : "Surface Swab CFU Assay",
        "description" : "Post-sterilization surface swab colony-forming unit assay of Mars lander deck panel",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/microbial-viability-assay"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/task-completion-metrics"
        },
        "name" : "Task Completion Metrics",
        "description" : "Performance metrics for tasks completed during training",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/telemedicine-communication"
        },
        "name" : "Telemedicine Communication",
        "description" : "Telemedicine communication request with clinical data and imaging payloads",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/telemedicine-consult-request"
        },
        "name" : "Telemedicine Consult Request",
        "description" : "Request for telemedicine consultation from crew medical officer to ground specialist",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/telemedicine-device"
        },
        "name" : "Telemedicine Device",
        "description" : "Medical device used for telemedicine in spaceflight operations",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/telemedicine-encounter"
        },
        "name" : "Telemedicine Encounter",
        "description" : "Telemedicine encounter between crew and ground medical team",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/telemedicine-equipment-cs"
        },
        "name" : "Telemedicine Equipment Code System",
        "description" : "Medical equipment used for telemedicine in spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/telemedicine-equipment-vs"
        },
        "name" : "Telemedicine Equipment Value Set",
        "description" : "Telemedicine equipment types",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/telemedicine-modality-cs"
        },
        "name" : "Telemedicine Modality Code System",
        "description" : "Telemedicine modalities for spaceflight medical operations",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/telemedicine-modality-vs"
        },
        "name" : "Telemedicine Modality Value Set",
        "description" : "Telemedicine modalities",
        "exampleBoolean" : false,
        "groupingId" : "AcuteOmics"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/temperature-measurement-method-cs"
        },
        "name" : "Temperature Measurement Method Code System",
        "description" : "Methods of body temperature measurement relevant to spaceflight",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/temperature-measurement-method-vs"
        },
        "name" : "Temperature Measurement Method Value Set",
        "description" : "Methods of body temperature measurement",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/time-scale-cs"
        },
        "name" : "Time Scale Code System",
        "description" : "Time scales and clock readouts used in space operations. Shared across planetary bodies: the Mars scales are defined now, and lunar and further atomic scales are added as new codes.",
        "exampleBoolean" : false,
        "groupingId" : "Timekeeping"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Observation"
          }
        ],
        "reference" : {
          "reference" : "Observation/Timekeeping-Fixture-2010-01-01"
        },
        "name" : "Timekeeping Fixture - 2010-01-01 UTC as Mars time",
        "description" : "Conformance fixture for Mars time conversion. The observation time 2010-01-01T00:00:00Z is annotated with its Mars Sol Date, MTC readout and MCE calendar date (Sunday, M-February 9, 1069 MCE; 09:28:45 MTC), the worked example published with MarsDate 2.0. It carries no clinical content.",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/tool-usage-assessment"
        },
        "name" : "Tool Usage Assessment",
        "description" : "Assessment of tool manipulation and usage effectiveness",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-011"
        },
        "name" : "Tortillas",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/total-decompression-time"
        },
        "name" : "Total Decompression Time",
        "description" : "Total time required for decompression including all stops",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/session-duration"
        },
        "name" : "Training Session Duration",
        "description" : "Duration of the neutral buoyancy training session",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/training-objectives"
        },
        "name" : "Training Session Objectives",
        "description" : "Specific training objectives for the session",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Questionnaire"
          }
        ],
        "reference" : {
          "reference" : "Questionnaire/TraumaEFASTQuestionnaire"
        },
        "name" : "Trauma EFAST Exam",
        "exampleBoolean" : true,
        "groupingId" : "FlightReadiness"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/treatment-duration"
        },
        "name" : "Treatment Duration",
        "description" : "Total duration of hyperbaric treatment",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-022"
        },
        "name" : "Tropical fruit salad",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/NASCOMRussianCentrifuge"
        },
        "name" : "TsPK Centrifuge Complex",
        "description" : "Russian cosmonaut centrifuge training facility",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/emergency-type"
        },
        "name" : "Type of Emergency",
        "description" : "Classification of the emergency situation",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/ultrasound-monitoring-device"
        },
        "name" : "Ultrasound Monitoring Device",
        "description" : "Point-of-care ultrasound device for IJV imaging (e.g., Butterfly iQ3)",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/underwater-communication-system"
        },
        "name" : "Underwater Communication System",
        "description" : "Communication equipment for underwater training operations",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/underwater-communication-systems-vs"
        },
        "name" : "Underwater Communication Systems",
        "description" : "Communication systems used in underwater training operations",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/underwater-communication-cs"
        },
        "name" : "Underwater Communication Systems",
        "description" : "Communication systems and protocols for underwater training operations",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/underwater-emergency-response"
        },
        "name" : "Underwater Emergency Response",
        "description" : "Emergency response procedures during underwater training operations",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/underwater-eva-simulation"
        },
        "name" : "Underwater EVA Simulation",
        "description" : "Extravehicular activity simulation conducted underwater",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/underwater-training-procedures-vs"
        },
        "name" : "Underwater Training Procedures",
        "description" : "Procedures and activities conducted during underwater training",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/UniversityOfPennsylvaniaHyperbaric"
        },
        "name" : "University of Pennsylvania Hyperbaric Center",
        "description" : "Academic hyperbaric medicine and research center",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "AdverseEvent"
          }
        ],
        "reference" : {
          "reference" : "AdverseEvent/Urinary-Retention-Post-Promethazine"
        },
        "name" : "Urinary Retention After Promethazine",
        "description" : "Urinary retention adverse event 4 hours after promethazine IM administration",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-adverse-event"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/UTMBAerospaceResearch"
        },
        "name" : "UTMB Aerospace Medicine Research",
        "description" : "University of Texas Medical Branch aerospace medicine program",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-005"
        },
        "name" : "Vanilla breakfast drink",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-013"
        },
        "name" : "Vegetable quiche",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "CodeSystem"
          }
        ],
        "reference" : {
          "reference" : "CodeSystem/venous-flow-metric-cs"
        },
        "name" : "Venous Flow Metric Code System",
        "description" : "Component codes for internal jugular vein flow directionality measurements",
        "exampleBoolean" : false,
        "groupingId" : "FitnessCardio"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:extension"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/vestibular-assessment"
        },
        "name" : "Vestibular Function Assessment",
        "description" : "Assessment of inner ear and balance function",
        "exampleBoolean" : false,
        "groupingId" : "DivingHyperbaric"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "ValueSet"
          }
        ],
        "reference" : {
          "reference" : "ValueSet/water-volume-units-vs"
        },
        "name" : "Water Volume Units",
        "description" : "Units for measuring water volume",
        "exampleBoolean" : false,
        "groupingId" : "NutritionMetabolic"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-resource-format",
            "valueCode" : "application/fhir+json"
          },
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Binary"
          }
        ],
        "reference" : {
          "reference" : "Binary/artemis-012"
        },
        "name" : "Wheat flat bread",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/WrightPattersonAerospaceResearch"
        },
        "name" : "Wright-Patterson Aerospace Research Laboratory",
        "description" : "USAF aerospace medicine research facility",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Device"
          }
        ],
        "reference" : {
          "reference" : "Device/xEMU-Suit-001"
        },
        "name" : "xEMU EVA Suit #001",
        "description" : "First xEMU suit certified for Artemis IV lunar surface EVAs",
        "exampleBoolean" : true
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "DeviceDefinition"
          }
        ],
        "reference" : {
          "reference" : "DeviceDefinition/xEVAS-LunarSuit-Def-001"
        },
        "name" : "xEVAS Lunar Suit Definition",
        "description" : "Axiom Space xEVAS suit definition for Artemis lunar surface operations",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/xevas-suit-definition"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/xevas-suit-definition"
        },
        "name" : "xEVAS Suit Definition",
        "description" : "Definition of an Exploration Extravehicular Activity Suit (xEVAS) including model, capabilities, and operational parameters",
        "exampleBoolean" : false,
        "groupingId" : "EnvironmentalEVA"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "StructureDefinition:resource"
          }
        ],
        "reference" : {
          "reference" : "StructureDefinition/space-location"
        },
        "name" : "xGeo Locations",
        "description" : "Base profile for locations in outer space past the Karman line, such as a spacecraft or space habitat.",
        "exampleBoolean" : false,
        "groupingId" : "CoreShared"
      },
      {
        "extension" : [
          {
            "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
            "valueString" : "Location"
          }
        ],
        "reference" : {
          "reference" : "Location/YuriGagarinCosmonautTrainingCenter"
        },
        "name" : "Yuri Gagarin Cosmonaut Training Center",
        "description" : "Russian cosmonaut training facility with underwater training capabilities",
        "exampleCanonical" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/neutral-buoyancy-facility"
      }
    ],
    "page" : {
      "extension" : [
        {
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "toc.html"
        }
      ],
      "nameUrl" : "toc.html",
      "title" : "Table of Contents",
      "generation" : "html",
      "page" : [
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "index.html"
            }
          ],
          "nameUrl" : "index.html",
          "title" : "Aerospace Medicine Implementation Guide",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "references.html"
            }
          ],
          "nameUrl" : "references.html",
          "title" : "References",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "eclss.html"
            }
          ],
          "nameUrl" : "eclss.html",
          "title" : "Life Support Systems (ECLSS) Telemetry",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "biomes.html"
            }
          ],
          "nameUrl" : "biomes.html",
          "title" : "Biospheres",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "space-agriculture.html"
            }
          ],
          "nameUrl" : "space-agriculture.html",
          "title" : "Space Agriculture",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "flight-readiness-pilots.html"
            }
          ],
          "nameUrl" : "flight-readiness-pilots.html",
          "title" : "EHR Use for Pilot Certification",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "screening-gimbal.html"
            }
          ],
          "nameUrl" : "screening-gimbal.html",
          "title" : "Gimbal Training",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "screening-analog.html"
            }
          ],
          "nameUrl" : "screening-analog.html",
          "title" : "Analog Mission Training",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "screening-astronaut.html"
            }
          ],
          "nameUrl" : "screening-astronaut.html",
          "title" : "Astronaut Training",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "nasa-medical-requirements.html"
            }
          ],
          "nameUrl" : "nasa-medical-requirements.html",
          "title" : "NASA Medical Requirements",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "occupational-physical-requirements.html"
            }
          ],
          "nameUrl" : "occupational-physical-requirements.html",
          "title" : "Occupational Physical Requirements",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "radiation-tracking.html"
            }
          ],
          "nameUrl" : "radiation-tracking.html",
          "title" : "Radiation Tracking",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "scuba-training.html"
            }
          ],
          "nameUrl" : "scuba-training.html",
          "title" : "SCUBA Training and Dive Operations",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "hyperbaric-medicine.html"
            }
          ],
          "nameUrl" : "hyperbaric-medicine.html",
          "title" : "Hyperbaric Medicine",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "nutrition.html"
            }
          ],
          "nameUrl" : "nutrition.html",
          "title" : "Nutrition",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "fitness.html"
            }
          ],
          "nameUrl" : "fitness.html",
          "title" : "Fitness",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "mentalhealth.html"
            }
          ],
          "nameUrl" : "mentalhealth.html",
          "title" : "Mental Health",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "motion-sickness.html"
            }
          ],
          "nameUrl" : "motion-sickness.html",
          "title" : "Motion Sickness",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "asma-2026-abstracts.html"
            }
          ],
          "nameUrl" : "asma-2026-abstracts.html",
          "title" : "AsMA 2026 Abstracts",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "blood-flow-restriction.html"
            }
          ],
          "nameUrl" : "blood-flow-restriction.html",
          "title" : "Blood Flow Restriction Training",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "crew-rescue.html"
            }
          ],
          "nameUrl" : "crew-rescue.html",
          "title" : "Crew Evacuation and Emergency Response",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "space-telemedicine.html"
            }
          ],
          "nameUrl" : "space-telemedicine.html",
          "title" : "Space Telemedicine",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "space-omics.html"
            }
          ],
          "nameUrl" : "space-omics.html",
          "title" : "Space Omics",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "planetary-protection.html"
            }
          ],
          "nameUrl" : "planetary-protection.html",
          "title" : "Planetary Protection",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "eva-systems.html"
            }
          ],
          "nameUrl" : "eva-systems.html",
          "title" : "EVA Systems",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "biomanufacturing.html"
            }
          ],
          "nameUrl" : "biomanufacturing.html",
          "title" : "Biomanufacturing",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "cardiovascular-countermeasures.html"
            }
          ],
          "nameUrl" : "cardiovascular-countermeasures.html",
          "title" : "Cardiovascular Countermeasures",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "metabolic-hibernation.html"
            }
          ],
          "nameUrl" : "metabolic-hibernation.html",
          "title" : "Metabolic Suppression / Therapeutic Hibernation",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "neurocognitive-monitoring.html"
            }
          ],
          "nameUrl" : "neurocognitive-monitoring.html",
          "title" : "Neurocognitive Monitoring",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "missions-artemis.html"
            }
          ],
          "nameUrl" : "missions-artemis.html",
          "title" : "Artemis",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "missions-marsdirect.html"
            }
          ],
          "nameUrl" : "missions-marsdirect.html",
          "title" : "Mars Direct",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "timekeeping.html"
            }
          ],
          "nameUrl" : "timekeeping.html",
          "title" : "Timekeeping",
          "generation" : "markdown"
        },
        {
          "extension" : [
            {
              "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
              "valueUrl" : "downloads.html"
            }
          ],
          "nameUrl" : "downloads.html",
          "title" : "Downloads",
          "generation" : "markdown"
        }
      ]
    },
    "parameter" : [
      {
        "code" : "path-resource",
        "value" : "input/capabilities"
      },
      {
        "code" : "path-resource",
        "value" : "input/examples"
      },
      {
        "code" : "path-resource",
        "value" : "input/extensions"
      },
      {
        "code" : "path-resource",
        "value" : "input/models"
      },
      {
        "code" : "path-resource",
        "value" : "input/operations"
      },
      {
        "code" : "path-resource",
        "value" : "input/profiles"
      },
      {
        "code" : "path-resource",
        "value" : "input/resources"
      },
      {
        "code" : "path-resource",
        "value" : "input/vocabulary"
      },
      {
        "code" : "path-resource",
        "value" : "input/maps"
      },
      {
        "code" : "path-resource",
        "value" : "input/testing"
      },
      {
        "code" : "path-resource",
        "value" : "input/history"
      },
      {
        "code" : "path-resource",
        "value" : "fsh-generated/resources"
      },
      {
        "code" : "path-pages",
        "value" : "template/config"
      },
      {
        "code" : "path-pages",
        "value" : "input/images"
      },
      {
        "code" : "path-tx-cache",
        "value" : "input-cache/txcache"
      }
    ]
  }
}

```
