# Space Radiation Dose Measurement Codes - Aerospace Medicine Implementation Guide v0.8.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Space Radiation Dose Measurement Codes**

## ValueSet: Space Radiation Dose Measurement Codes (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/space-radiation-dose-codes-vs | *Version*:0.8.0 |
| Active as of 2026-12-07 | *Computable Name*:SpaceRadiationDoseCodesVS |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Codes for radiation dose measurements in space environments: LOINC total-dose and dose-rate codes plus source-specific dose codes from the Space Radiation Code System. 

 **References** 

* [Space Radiation Exposure](StructureDefinition-space-radiation-exposure.md)

### Logical Definition (CLD)

 

### Expansion

-------

 Explanation of the columns that may appear on this page: 

| | |
| :--- | :--- |
| Level | A few code lists that FHIR defines are hierarchical - each code is assigned a level. In this scheme, some codes are under other codes, and imply that the code they are under also applies |
| System | The source of the definition of the code (when the value set draws in codes defined elsewhere) |
| Code | The code (used as the code in the resource instance) |
| Display | The display (used in the*display*element of a[Coding](http://hl7.org/fhir/R4/datatypes.html#Coding)). If there is no display, implementers should not simply display the code, but map the concept into their application |
| Definition | An explanation of the meaning of the concept |
| Comments | Additional notes about how to use the code |



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "space-radiation-dose-codes-vs",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/space-radiation-dose-codes-vs",
  "version" : "0.8.0",
  "name" : "SpaceRadiationDoseCodesVS",
  "title" : "Space Radiation Dose Measurement Codes",
  "status" : "active",
  "experimental" : true,
  "date" : "2026-12-07T21:40:38-07:00",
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
  "description" : "Codes for radiation dose measurements in space environments: LOINC total-dose and dose-rate codes plus source-specific dose codes from the Space Radiation Code System.",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "compose" : {
    "include" : [
      {
        "system" : "http://loinc.org",
        "concept" : [
          {
            "code" : "73536-5",
            "display" : "Radiation dose total"
          },
          {
            "code" : "77638-4",
            "display" : "Irradiation dose rate"
          }
        ]
      },
      {
        "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/space-radiation-cs",
        "concept" : [
          {
            "code" : "gcr-dose"
          },
          {
            "code" : "spe-dose"
          },
          {
            "code" : "trapped-dose"
          },
          {
            "code" : "secondary-dose"
          },
          {
            "code" : "neutron-dose"
          }
        ]
      }
    ]
  }
}

```
