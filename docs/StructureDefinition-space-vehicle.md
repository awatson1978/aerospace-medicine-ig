# Space Vehicle - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Space Vehicle**

## Resource Profile: Space Vehicle 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-vehicle | *Version*:0.8.2 |
| Draft as of 2026-12-08 | *Computable Name*:SpaceVehicle |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Base profile for vehicles that maintain controlled environments or life support systems (spacecraft, pressurized rovers, submarines, etc.). 

**Usages:**

* Examples for this Profile: [Crew Dragon Endeavour](Location-CrewDragonEndeavour.md), [Crew Dragon Resilience](Location-CrewDragonResilience.md), [Mars Ascent Vehicle](Location-MarsAscentVehicle.md), [Mars Transit Vehicle](Location-MarsTransitVehicle.md)...Show 2 more,[Soyuz MS](Location-SoyuzMS.md)and[Boeing Starliner Calypso](Location-StarlinerCalypso.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/mitre.fhir.spacehealth|current/StructureDefinition/space-vehicle)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-space-vehicle.csv), [Excel](StructureDefinition-space-vehicle.xlsx), [Schematron](StructureDefinition-space-vehicle.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "space-vehicle",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-vehicle",
  "version" : "0.8.2",
  "name" : "SpaceVehicle",
  "title" : "Space Vehicle",
  "status" : "draft",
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
  "description" : "Base profile for vehicles that maintain controlled environments or life support systems (spacecraft, pressurized rovers, submarines, etc.).",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "fhirVersion" : "4.0.1",
  "mapping" : [
    {
      "identity" : "rim",
      "uri" : "http://hl7.org/v3",
      "name" : "RIM Mapping"
    },
    {
      "identity" : "w5",
      "uri" : "http://hl7.org/fhir/fivews",
      "name" : "FiveWs Pattern Mapping"
    }
  ],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Location",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Location",
  "derivation" : "constraint",
  "differential" : {
    "element" : [
      {
        "id" : "Location",
        "path" : "Location"
      }
    ]
  }
}

```
