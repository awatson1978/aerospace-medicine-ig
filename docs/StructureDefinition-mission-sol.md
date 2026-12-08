# Mission Sol - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Mission Sol**

## Extension: Mission Sol 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mission-sol | *Version*:0.8.2 |
| Active as of 2026-12-08 | *Computable Name*:MissionSol |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

Ordinal Mars sol relative to a mission-defined epoch, such as landing. Sol 0 is the sol containing the anchor instant and the count increases at each local mean solar midnight at the mission site, unless the definition states another convention. Distinct from Flight Day (days since launch), from an MCE calendar date and from the Mars Sol Date.

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [Autonomous Medical Encounter](StructureDefinition-autonomous-medical-encounter.md)
* Examples for this Extension: [Encounter/Emergency-Appendicitis-Sol189](Encounter-Emergency-Appendicitis-Sol189.md)
* Search Parameters using this Extension: [MissionSol](SearchParameter-mission-sol.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/mitre.fhir.spacehealth|current/StructureDefinition/mission-sol)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-mission-sol.csv), [Excel](StructureDefinition-mission-sol.xlsx), [Schematron](StructureDefinition-mission-sol.sch) 

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "mission-sol",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mission-sol",
  "version" : "0.8.2",
  "name" : "MissionSol",
  "title" : "Mission Sol",
  "status" : "active",
  "date" : "2026-12-08T08:07:57-07:00",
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
  "description" : "Ordinal Mars sol relative to a mission-defined epoch, such as landing. Sol 0 is the sol containing the anchor instant and the count increases at each local mean solar midnight at the mission site, unless the definition states another convention. Distinct from Flight Day (days since launch), from an MCE calendar date and from the Mars Sol Date.",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "fhirVersion" : "4.0.1",
  "mapping" : [
    {
      "identity" : "rim",
      "uri" : "http://hl7.org/v3",
      "name" : "RIM Mapping"
    }
  ],
  "kind" : "complex-type",
  "abstract" : false,
  "context" : [
    {
      "type" : "element",
      "expression" : "Encounter"
    },
    {
      "type" : "element",
      "expression" : "Observation"
    },
    {
      "type" : "element",
      "expression" : "Procedure"
    },
    {
      "type" : "element",
      "expression" : "Condition"
    },
    {
      "type" : "element",
      "expression" : "AdverseEvent"
    },
    {
      "type" : "element",
      "expression" : "MedicationAdministration"
    }
  ],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [
      {
        "id" : "Extension",
        "path" : "Extension",
        "short" : "Mission Sol",
        "definition" : "Ordinal Mars sol relative to a mission-defined epoch, such as landing. Sol 0 is the sol containing the anchor instant and the count increases at each local mean solar midnight at the mission site, unless the definition states another convention. Distinct from Flight Day (days since launch), from an MCE calendar date and from the Mars Sol Date.",
        "constraint" : [
          {
            "key" : "msol-1",
            "severity" : "error",
            "human" : "A mission sol needs an anchor instant or a mission context that defines its epoch",
            "expression" : "extension('anchorInstant').exists() or extension('missionContext').exists()",
            "source" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mission-sol"
          }
        ]
      },
      {
        "id" : "Extension.extension",
        "path" : "Extension.extension",
        "min" : 1
      },
      {
        "id" : "Extension.extension:number",
        "path" : "Extension.extension",
        "sliceName" : "number",
        "short" : "Mission sol number",
        "min" : 1,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:number.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:number.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "number"
      },
      {
        "id" : "Extension.extension:number.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "integer"
          }
        ]
      },
      {
        "id" : "Extension.extension:anchorInstant",
        "path" : "Extension.extension",
        "sliceName" : "anchorInstant",
        "short" : "Instant that defines Sol 0, for example landing",
        "min" : 0,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:anchorInstant.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:anchorInstant.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "anchorInstant"
      },
      {
        "id" : "Extension.extension:anchorInstant.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "instant"
          }
        ]
      },
      {
        "id" : "Extension.extension:missionContext",
        "path" : "Extension.extension",
        "sliceName" : "missionContext",
        "short" : "Mission encounter that defines the epoch and counting convention",
        "min" : 0,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:missionContext.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:missionContext.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "missionContext"
      },
      {
        "id" : "Extension.extension:missionContext.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "Reference",
            "targetProfile" : ["http://hl7.org/fhir/StructureDefinition/Encounter"]
          }
        ]
      },
      {
        "id" : "Extension.extension:definition",
        "path" : "Extension.extension",
        "sliceName" : "definition",
        "short" : "Specification of the counting convention",
        "min" : 0,
        "max" : "1"
      },
      {
        "id" : "Extension.extension:definition.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:definition.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "definition"
      },
      {
        "id" : "Extension.extension:definition.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "uri"
          }
        ]
      },
      {
        "id" : "Extension.url",
        "path" : "Extension.url",
        "fixedUri" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mission-sol"
      },
      {
        "id" : "Extension.value[x]",
        "path" : "Extension.value[x]",
        "max" : "0"
      }
    ]
  }
}

```
