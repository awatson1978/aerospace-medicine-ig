# Radiation Shielding - Aerospace Medicine Implementation Guide v0.7.9

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Radiation Shielding**

## Extension: Radiation Shielding 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/radiation-shielding | *Version*:0.7.9 |
| Active as of 2026-12-07 | *Computable Name*:RadiationShielding |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

Shielding mass and composition for habitat or vehicle

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [Habitat Location](StructureDefinition-habitat-location.md)
* Examples for this Extension: [Lunar Gateway - HALO Module](Location-Gateway-HALO-Module.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/mitre.fhir.spacehealth|current/StructureDefinition/radiation-shielding)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-radiation-shielding.csv), [Excel](StructureDefinition-radiation-shielding.xlsx), [Schematron](StructureDefinition-radiation-shielding.sch) 

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "radiation-shielding",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/radiation-shielding",
  "version" : "0.7.9",
  "name" : "RadiationShielding",
  "title" : "Radiation Shielding",
  "status" : "active",
  "date" : "2026-12-07T20:40:42-07:00",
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
  "description" : "Shielding mass and composition for habitat or vehicle",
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
      "expression" : "Device"
    },
    {
      "type" : "element",
      "expression" : "Location"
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
        "short" : "Radiation Shielding",
        "definition" : "Shielding mass and composition for habitat or vehicle"
      },
      {
        "id" : "Extension.extension:shieldingMass",
        "path" : "Extension.extension",
        "sliceName" : "shieldingMass",
        "short" : "Shielding mass (g/cm²)",
        "min" : 0,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:shieldingMass.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:shieldingMass.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "shieldingMass"
      },
      {
        "id" : "Extension.extension:shieldingMass.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "Quantity"
          }
        ]
      },
      {
        "id" : "Extension.extension:shieldingComposition",
        "path" : "Extension.extension",
        "sliceName" : "shieldingComposition",
        "short" : "Shielding material composition",
        "min" : 0,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:shieldingComposition.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:shieldingComposition.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "shieldingComposition"
      },
      {
        "id" : "Extension.extension:shieldingComposition.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "string"
          }
        ]
      },
      {
        "id" : "Extension.url",
        "path" : "Extension.url",
        "fixedUri" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/radiation-shielding"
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
