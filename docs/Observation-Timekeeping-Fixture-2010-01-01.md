# Timekeeping Fixture - 2010-01-01 UTC as Mars time - Aerospace Medicine Implementation Guide v0.8.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Timekeeping Fixture - 2010-01-01 UTC as Mars time**

## Example Observation: Timekeeping Fixture - 2010-01-01 UTC as Mars time

Information Source: [https://awatson1978.github.io/aerospace-medicine-ig/provenance/synthetic](https://awatson1978.github.io/aerospace-medicine-ig/provenance/synthetic)

Tag: test health data (Details: ActReason code HTEST = 'test health data')

**status**: Final

**code**: Timekeeping conformance fixture (no clinical content)

**effective**: 2010-01-01 00:00:00+0000

**value**: No clinical value; see the annotated effective time



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "Timekeeping-Fixture-2010-01-01",
  "meta" : {
    "source" : "https://awatson1978.github.io/aerospace-medicine-ig/provenance/synthetic",
    "tag" : [
      {
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ActReason",
        "code" : "HTEST",
        "display" : "test health data"
      }
    ]
  },
  "status" : "final",
  "code" : {
    "text" : "Timekeeping conformance fixture (no clinical content)"
  },
  "effectiveDateTime" : "2010-01-01T00:00:00Z",
  "_effectiveDateTime" : {
    "extension" : [
      {
        "extension" : [
          {
            "url" : "marsSolDate",
            "valueDecimal" : 48346.39498
          },
          {
            "url" : "algorithm",
            "valueUri" : "https://www.giss.nasa.gov/tools/mars24/help/algorithm.html"
          },
          {
            "url" : "algorithmVersion",
            "valueString" : "AM2000"
          },
          {
            "url" : "displayScale",
            "valueCode" : "MTC"
          },
          {
            "url" : "display",
            "valueString" : "09:28:45 MTC"
          },
          {
            "url" : "solarLongitude",
            "valueQuantity" : {
              "value" : 31.61,
              "unit" : "deg",
              "system" : "http://unitsofmeasure.org",
              "code" : "deg"
            }
          }
        ],
        "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mars-time-coordinate"
      },
      {
        "extension" : [
          {
            "url" : "calendar",
            "valueCode" : "mce"
          },
          {
            "url" : "year",
            "valuePositiveInt" : 1069
          },
          {
            "url" : "month",
            "valuePositiveInt" : 3
          },
          {
            "url" : "sol",
            "valuePositiveInt" : 9
          },
          {
            "url" : "algorithm",
            "valueUri" : "https://github.com/Hal9000/MarsDate"
          },
          {
            "url" : "algorithmVersion",
            "valueString" : "2.0.1"
          },
          {
            "url" : "solOfYear",
            "valuePositiveInt" : 65
          },
          {
            "url" : "weekday",
            "valueCode" : "sun"
          },
          {
            "url" : "display",
            "valueString" : "Sunday, M-February 9, 1069 MCE"
          }
        ],
        "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mce-calendar-date"
      }
    ]
  },
  "valueString" : "No clinical value; see the annotated effective time"
}

```
