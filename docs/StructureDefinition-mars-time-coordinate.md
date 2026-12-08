# Mars Time Coordinate - Aerospace Medicine Implementation Guide v0.8.1

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Mars Time Coordinate**

## Extension: Mars Time Coordinate 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mars-time-coordinate | *Version*:0.8.1 |
| Active as of 2026-12-07 | *Computable Name*:MarsTimeCoordinate |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

The Mars Sol Date of the instant recorded in the FHIR dateTime or instant that carries this extension, with an optional clock readout. An alternate representation of the same physical instant; it never replaces the native FHIR value. Clock readouts are derived from marsSolDate and are for display only.

**Context of Use**

**Usage info**

**Usages:**

* Examples for this Extension: [Encounter/Emergency-Appendicitis-Sol189](Encounter-Emergency-Appendicitis-Sol189.md) and [Observation/Timekeeping-Fixture-2010-01-01](Observation-Timekeeping-Fixture-2010-01-01.md)
* Search Parameters using this Extension: [MarsMsd](SearchParameter-mars-msd.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/mitre.fhir.spacehealth|current/StructureDefinition/mars-time-coordinate)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-mars-time-coordinate.csv), [Excel](StructureDefinition-mars-time-coordinate.xlsx), [Schematron](StructureDefinition-mars-time-coordinate.sch) 

#### Terminology Bindings

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "mars-time-coordinate",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mars-time-coordinate",
  "version" : "0.8.1",
  "name" : "MarsTimeCoordinate",
  "title" : "Mars Time Coordinate",
  "status" : "active",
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
  "description" : "The Mars Sol Date of the instant recorded in the FHIR dateTime or instant that carries this extension, with an optional clock readout. An alternate representation of the same physical instant; it never replaces the native FHIR value. Clock readouts are derived from marsSolDate and are for display only.",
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
      "expression" : "dateTime"
    },
    {
      "type" : "element",
      "expression" : "instant"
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
        "short" : "Mars Time Coordinate",
        "definition" : "The Mars Sol Date of the instant recorded in the FHIR dateTime or instant that carries this extension, with an optional clock readout. An alternate representation of the same physical instant; it never replaces the native FHIR value. Clock readouts are derived from marsSolDate and are for display only.",
        "constraint" : [
          {
            "key" : "mtc-1",
            "severity" : "error",
            "human" : "A local solar display (LMST or LTST) requires the location whose longitude was used to compute it",
            "expression" : "extension('displayScale').where(value = 'LMST' or value = 'LTST').exists() implies extension('location').exists()",
            "source" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mars-time-coordinate"
          }
        ]
      },
      {
        "id" : "Extension.extension",
        "path" : "Extension.extension",
        "min" : 3
      },
      {
        "id" : "Extension.extension:marsSolDate",
        "path" : "Extension.extension",
        "sliceName" : "marsSolDate",
        "short" : "Mars Sol Date (MSD): continuous count of mean solar sols; the fractional part is the fraction of the sol elapsed since Airy-0 mean midnight",
        "min" : 1,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:marsSolDate.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:marsSolDate.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "marsSolDate"
      },
      {
        "id" : "Extension.extension:marsSolDate.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "decimal"
          }
        ]
      },
      {
        "id" : "Extension.extension:displayScale",
        "path" : "Extension.extension",
        "sliceName" : "displayScale",
        "short" : "Time scale of the display string: MTC | MXT | LMST | LTST",
        "min" : 0,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:displayScale.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:displayScale.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "displayScale"
      },
      {
        "id" : "Extension.extension:displayScale.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "code"
          }
        ],
        "binding" : {
          "strength" : "required",
          "valueSet" : "https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/mars-time-scale-vs"
        }
      },
      {
        "id" : "Extension.extension:display",
        "path" : "Extension.extension",
        "sliceName" : "display",
        "short" : "Clock readout in the display scale, for example 09:28:45 MTC. Not a FHIR time: Mars clock units are not SI units",
        "min" : 0,
        "max" : "1"
      },
      {
        "id" : "Extension.extension:display.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:display.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "display"
      },
      {
        "id" : "Extension.extension:display.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "string"
          }
        ]
      },
      {
        "id" : "Extension.extension:location",
        "path" : "Extension.extension",
        "sliceName" : "location",
        "short" : "Location whose east-positive longitude was used for an LMST or LTST display",
        "min" : 0,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:location.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:location.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "location"
      },
      {
        "id" : "Extension.extension:location.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "Reference",
            "targetProfile" : ["http://hl7.org/fhir/StructureDefinition/Location"]
          }
        ]
      },
      {
        "id" : "Extension.extension:solarLongitude",
        "path" : "Extension.extension",
        "sliceName" : "solarLongitude",
        "short" : "Areocentric solar longitude Ls in degrees (season)",
        "min" : 0,
        "max" : "1"
      },
      {
        "id" : "Extension.extension:solarLongitude.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:solarLongitude.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "solarLongitude"
      },
      {
        "id" : "Extension.extension:solarLongitude.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "Quantity"
          }
        ]
      },
      {
        "id" : "Extension.extension:solarLongitude.value[x].system",
        "path" : "Extension.extension.value[x].system",
        "patternUri" : "http://unitsofmeasure.org"
      },
      {
        "id" : "Extension.extension:solarLongitude.value[x].code",
        "path" : "Extension.extension.value[x].code",
        "patternCode" : "deg"
      },
      {
        "id" : "Extension.extension:algorithm",
        "path" : "Extension.extension",
        "sliceName" : "algorithm",
        "short" : "Specification of the conversion algorithm used",
        "min" : 1,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:algorithm.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:algorithm.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "algorithm"
      },
      {
        "id" : "Extension.extension:algorithm.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "uri"
          }
        ]
      },
      {
        "id" : "Extension.extension:algorithmVersion",
        "path" : "Extension.extension",
        "sliceName" : "algorithmVersion",
        "short" : "Version or edition of the conversion algorithm",
        "min" : 1,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:algorithmVersion.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:algorithmVersion.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "algorithmVersion"
      },
      {
        "id" : "Extension.extension:algorithmVersion.value[x]",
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
        "fixedUri" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mars-time-coordinate"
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
