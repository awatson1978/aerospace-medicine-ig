# Martian Common Era Calendar Date - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Martian Common Era Calendar Date**

## Extension: Martian Common Era Calendar Date 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mce-calendar-date | *Version*:0.8.2 |
| Active as of 2026-12-08 | *Computable Name*:MCECalendarDate |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

Martian Common Era (MCE) civil date of the sol, at the Mars prime meridian, that contains the instant recorded in the FHIR dateTime or instant carrying this extension. A calendar projection for people: MCE is unofficial, the date names a sol and not an instant, and the native FHIR value and the Mars Time Coordinate establish the instant.

**Context of Use**

**Usage info**

**Usages:**

* Examples for this Extension: [Encounter/Emergency-Appendicitis-Sol189](Encounter-Emergency-Appendicitis-Sol189.md) and [Observation/Timekeeping-Fixture-2010-01-01](Observation-Timekeeping-Fixture-2010-01-01.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/mitre.fhir.spacehealth|current/StructureDefinition/mce-calendar-date)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-mce-calendar-date.csv), [Excel](StructureDefinition-mce-calendar-date.xlsx), [Schematron](StructureDefinition-mce-calendar-date.sch) 

#### Terminology Bindings

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "mce-calendar-date",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mce-calendar-date",
  "version" : "0.8.2",
  "name" : "MCECalendarDate",
  "title" : "Martian Common Era Calendar Date",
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
  "description" : "Martian Common Era (MCE) civil date of the sol, at the Mars prime meridian, that contains the instant recorded in the FHIR dateTime or instant carrying this extension. A calendar projection for people: MCE is unofficial, the date names a sol and not an instant, and the native FHIR value and the Mars Time Coordinate establish the instant.",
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
    },
    {
      "type" : "element",
      "expression" : "date"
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
        "short" : "Martian Common Era Calendar Date",
        "definition" : "Martian Common Era (MCE) civil date of the sol, at the Mars prime meridian, that contains the instant recorded in the FHIR dateTime or instant carrying this extension. A calendar projection for people: MCE is unofficial, the date names a sol and not an instant, and the native FHIR value and the Mars Time Coordinate establish the instant.",
        "constraint" : [
          {
            "key" : "mce-1",
            "severity" : "error",
            "human" : "MCE month is 1 to 24",
            "expression" : "extension('month').value <= 24",
            "source" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mce-calendar-date"
          },
          {
            "key" : "mce-2",
            "severity" : "error",
            "human" : "MCE sol of month is 1 to 28",
            "expression" : "extension('sol').value <= 28",
            "source" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mce-calendar-date"
          },
          {
            "key" : "mce-3",
            "severity" : "error",
            "human" : "Month 24 (Taurus) has 25 sols in a long year and 24 in a short year. Odd years are long, even years short, multiples of 10 long, multiples of 100 short, multiples of 1000 long.",
            "expression" : "extension('month').value = 24 implies (extension('sol').value <= 24 or (extension('sol').value = 25 and extension('year').value.toInteger().select(($this mod 10 != 0 and $this mod 2 = 1) or ($this mod 10 = 0 and ($this mod 1000 = 0 or $this mod 100 != 0)))))",
            "source" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mce-calendar-date"
          }
        ]
      },
      {
        "id" : "Extension.extension",
        "path" : "Extension.extension",
        "min" : 6
      },
      {
        "id" : "Extension.extension:calendar",
        "path" : "Extension.extension",
        "sliceName" : "calendar",
        "short" : "Calendar system: mce",
        "min" : 1,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:calendar.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:calendar.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "calendar"
      },
      {
        "id" : "Extension.extension:calendar.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "code"
          }
        ],
        "patternCode" : "mce",
        "binding" : {
          "strength" : "required",
          "valueSet" : "https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/mars-calendar-system-vs"
        }
      },
      {
        "id" : "Extension.extension:year",
        "path" : "Extension.extension",
        "sliceName" : "year",
        "short" : "MCE year",
        "min" : 1,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:year.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:year.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "year"
      },
      {
        "id" : "Extension.extension:year.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "positiveInt"
          }
        ]
      },
      {
        "id" : "Extension.extension:month",
        "path" : "Extension.extension",
        "sliceName" : "month",
        "short" : "MCE month, 1 to 24",
        "min" : 1,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:month.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:month.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "month"
      },
      {
        "id" : "Extension.extension:month.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "positiveInt"
          }
        ]
      },
      {
        "id" : "Extension.extension:sol",
        "path" : "Extension.extension",
        "sliceName" : "sol",
        "short" : "Sol of the month, 1 to 28 (month 24 has 24 or 25)",
        "min" : 1,
        "max" : "1",
        "mustSupport" : true
      },
      {
        "id" : "Extension.extension:sol.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:sol.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "sol"
      },
      {
        "id" : "Extension.extension:sol.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "positiveInt"
          }
        ]
      },
      {
        "id" : "Extension.extension:solOfYear",
        "path" : "Extension.extension",
        "sliceName" : "solOfYear",
        "short" : "Sol of the year, 1 to 669",
        "min" : 0,
        "max" : "1"
      },
      {
        "id" : "Extension.extension:solOfYear.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:solOfYear.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "solOfYear"
      },
      {
        "id" : "Extension.extension:solOfYear.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "positiveInt"
          }
        ]
      },
      {
        "id" : "Extension.extension:weekday",
        "path" : "Extension.extension",
        "sliceName" : "weekday",
        "short" : "Day of the seven-sol week",
        "min" : 0,
        "max" : "1"
      },
      {
        "id" : "Extension.extension:weekday.extension",
        "path" : "Extension.extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.extension:weekday.url",
        "path" : "Extension.extension.url",
        "fixedUri" : "weekday"
      },
      {
        "id" : "Extension.extension:weekday.value[x]",
        "path" : "Extension.extension.value[x]",
        "type" : [
          {
            "code" : "code"
          }
        ],
        "binding" : {
          "strength" : "required",
          "valueSet" : "https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/mce-weekday-vs"
        }
      },
      {
        "id" : "Extension.extension:display",
        "path" : "Extension.extension",
        "sliceName" : "display",
        "short" : "Human-readable date, for example Sunday, M-February 9, 1069 MCE",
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
        "id" : "Extension.extension:algorithm",
        "path" : "Extension.extension",
        "sliceName" : "algorithm",
        "short" : "Specification of the calendar algorithm (epoch and leap rule) used",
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
        "short" : "Version of the calendar algorithm",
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
        "fixedUri" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mce-calendar-date"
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
