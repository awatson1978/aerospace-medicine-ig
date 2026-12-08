# Space Nutrition Product - Aerospace Medicine Implementation Guide v0.7.9

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Space Nutrition Product**

## Resource Profile: Space Nutrition Product 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-nutrition-product | *Version*:0.7.9 |
| Active as of 2026-12-07 | *Computable Name*:SpaceNutritionProduct |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Space-rated food, supplements, and electrolytes with mission-specific properties 

**Usages:**

* This Profile is not used by any profiles in this Implementation Guide

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/mitre.fhir.spacehealth|current/StructureDefinition/space-nutrition-product)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-space-nutrition-product.csv), [Excel](StructureDefinition-space-nutrition-product.xlsx), [Schematron](StructureDefinition-space-nutrition-product.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "space-nutrition-product",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-nutrition-product",
  "version" : "0.7.9",
  "name" : "SpaceNutritionProduct",
  "title" : "Space Nutrition Product",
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
  "description" : "Space-rated food, supplements, and electrolytes with mission-specific properties",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "fhirVersion" : "4.0.1",
  "mapping" : [
    {
      "identity" : "script10.6",
      "uri" : "http://ncpdp.org/SCRIPT10_6",
      "name" : "Mapping to NCPDP SCRIPT 10.6"
    },
    {
      "identity" : "rim",
      "uri" : "http://hl7.org/v3",
      "name" : "RIM Mapping"
    },
    {
      "identity" : "w5",
      "uri" : "http://hl7.org/fhir/fivews",
      "name" : "FiveWs Pattern Mapping"
    },
    {
      "identity" : "v2",
      "uri" : "http://hl7.org/v2",
      "name" : "HL7 v2 Mapping"
    }
  ],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Medication",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Medication",
  "derivation" : "constraint",
  "differential" : {
    "element" : [
      {
        "id" : "Medication",
        "path" : "Medication"
      },
      {
        "id" : "Medication.extension",
        "path" : "Medication.extension",
        "slicing" : {
          "discriminator" : [
            {
              "type" : "value",
              "path" : "url"
            }
          ],
          "ordered" : false,
          "rules" : "open"
        }
      },
      {
        "id" : "Medication.extension:rehydrationRequirement",
        "path" : "Medication.extension",
        "sliceName" : "rehydrationRequirement",
        "short" : "Water needed for preparation",
        "min" : 0,
        "max" : "1",
        "type" : [
          {
            "code" : "Extension",
            "profile" : [
              "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/rehydration-requirement"
            ]
          }
        ],
        "mustSupport" : true
      },
      {
        "id" : "Medication.extension:shelfLifeDecay",
        "path" : "Medication.extension",
        "sliceName" : "shelfLifeDecay",
        "short" : "Degradation rate in space conditions",
        "min" : 0,
        "max" : "1",
        "type" : [
          {
            "code" : "Extension",
            "profile" : [
              "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/shelf-life-decay"
            ]
          }
        ],
        "mustSupport" : true
      },
      {
        "id" : "Medication.code",
        "path" : "Medication.code",
        "mustSupport" : true,
        "binding" : {
          "strength" : "preferred",
          "valueSet" : "https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/space-nutrition-type-vs"
        }
      },
      {
        "id" : "Medication.status",
        "path" : "Medication.status",
        "mustSupport" : true
      },
      {
        "id" : "Medication.manufacturer",
        "path" : "Medication.manufacturer",
        "mustSupport" : true
      },
      {
        "id" : "Medication.form",
        "path" : "Medication.form",
        "mustSupport" : true,
        "binding" : {
          "strength" : "preferred",
          "valueSet" : "https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/space-nutrition-type-vs"
        }
      },
      {
        "id" : "Medication.batch.lotNumber",
        "path" : "Medication.batch.lotNumber",
        "mustSupport" : true
      },
      {
        "id" : "Medication.batch.expirationDate",
        "path" : "Medication.batch.expirationDate",
        "mustSupport" : true
      }
    ]
  }
}

```
