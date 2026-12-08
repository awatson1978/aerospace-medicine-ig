# Autonomous Medical Encounter - Appendicitis Sol 189 - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Autonomous Medical Encounter - Appendicitis Sol 189**

## Example Encounter: Autonomous Medical Encounter - Appendicitis Sol 189

Information Source: [https://awatson1978.github.io/aerospace-medicine-ig/provenance/synthetic](https://awatson1978.github.io/aerospace-medicine-ig/provenance/synthetic)

Profile: [Autonomous Medical Encounter](StructureDefinition-autonomous-medical-encounter.md)

Tag: test health data (Details: ActReason code HTEST = 'test health data')

**Communication Delay**: 15.2 min(Details: UCUM codemin = 'min')

**Mission Context**: [Encounter: status = in-progress; class = field (ActCode#FLD); period = 2040-09-01 00:00:00+0000 --> (ongoing); reasonCode =](Encounter-MarsDirectMission2040.md)

> **Mission Sol**
* number: 189
* anchorInstant: 2041-03-01 00:00:00+0000
* missionContext: [Encounter: status = in-progress; class = field (ActCode#FLD); period = 2040-09-01 00:00:00+0000 --> (ongoing); reasonCode =](Encounter-MarsDirectMission2040.md)
* definition: [https://awatson1978.github.io/aerospace-medicine-ig/timekeeping.html#mission-sol](https://awatson1978.github.io/aerospace-medicine-ig/timekeeping.html#mission-sol)

**status**: Finished

**class**: [ActCode: EMER](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActCode.html#v3-ActCode-EMER) (emergency)

**subject**: [Daniel Okafor Male, DoB: 1992-11-08 ( https://awatson1978.github.io/aerospace-medicine-ig/identifier/astronaut-id#AST-2029-002)](Patient-MarsCrewMember2.md)

**period**: 2041-09-11 05:54:00+0000 --> 2041-09-12 10:54:00+0000

**reasonCode**: Acute appendicitis

### Diagnoses

| | | |
| :--- | :--- | :--- |
| - | **Condition** | **Use** |
| * | Acute appendicitis, confirmed by ultrasound | Admission diagnosis |

### Hospitalizations

| | |
| :--- | :--- |
| - | **DischargeDisposition** |
| * | Crew Medical Officer performed successful appendectomy with ground guidance. Patient stable post-op, full recovery expected. Demonstrates autonomous medical capability critical for Mars missions. |



## Resource Content

```json
{
  "resourceType" : "Encounter",
  "id" : "Emergency-Appendicitis-Sol189",
  "meta" : {
    "source" : "https://awatson1978.github.io/aerospace-medicine-ig/provenance/synthetic",
    "profile" : [
      "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/autonomous-medical-encounter"
    ],
    "tag" : [
      {
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ActReason",
        "code" : "HTEST",
        "display" : "test health data"
      }
    ]
  },
  "extension" : [
    {
      "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/communication-delay",
      "valueQuantity" : {
        "value" : 15.2,
        "unit" : "min",
        "system" : "http://unitsofmeasure.org",
        "code" : "min"
      }
    },
    {
      "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mission-context",
      "valueReference" : {
        "reference" : "Encounter/MarsDirectMission2040"
      }
    },
    {
      "extension" : [
        {
          "url" : "number",
          "valueInteger" : 189
        },
        {
          "url" : "anchorInstant",
          "valueInstant" : "2041-03-01T00:00:00Z"
        },
        {
          "url" : "missionContext",
          "valueReference" : {
            "reference" : "Encounter/MarsDirectMission2040"
          }
        },
        {
          "url" : "definition",
          "valueUri" : "https://awatson1978.github.io/aerospace-medicine-ig/timekeeping.html#mission-sol"
        }
      ],
      "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mission-sol"
    }
  ],
  "status" : "finished",
  "class" : {
    "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
    "code" : "EMER",
    "display" : "emergency"
  },
  "subject" : {
    "reference" : "Patient/MarsCrewMember2"
  },
  "period" : {
    "start" : "2041-09-11T05:54:00Z",
    "_start" : {
      "extension" : [
        {
          "extension" : [
            {
              "url" : "marsSolDate",
              "valueDecimal" : 59612.91024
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
              "valueCode" : "LMST"
            },
            {
              "url" : "display",
              "valueString" : "03:00:44 LMST"
            },
            {
              "url" : "location",
              "valueReference" : {
                "reference" : "Location/MarsHabitat-Jezero"
              }
            },
            {
              "url" : "solarLongitude",
              "valueQuantity" : {
                "value" : 341.53,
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
              "valuePositiveInt" : 1085
            },
            {
              "url" : "month",
              "valuePositiveInt" : 23
            },
            {
              "url" : "sol",
              "valuePositiveInt" : 17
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
              "valuePositiveInt" : 633
            },
            {
              "url" : "weekday",
              "valueCode" : "wed"
            },
            {
              "url" : "display",
              "valueString" : "Wednesday, M-December 17, 1085 MCE"
            }
          ],
          "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mce-calendar-date"
        }
      ]
    },
    "end" : "2041-09-12T10:54:00Z",
    "_end" : {
      "extension" : [
        {
          "extension" : [
            {
              "url" : "marsSolDate",
              "valueDecimal" : 59614.08624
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
              "valueCode" : "LMST"
            },
            {
              "url" : "display",
              "valueString" : "07:14:11 LMST"
            },
            {
              "url" : "location",
              "valueReference" : {
                "reference" : "Location/MarsHabitat-Jezero"
              }
            },
            {
              "url" : "solarLongitude",
              "valueQuantity" : {
                "value" : 342.17,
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
              "valuePositiveInt" : 1085
            },
            {
              "url" : "month",
              "valuePositiveInt" : 23
            },
            {
              "url" : "sol",
              "valuePositiveInt" : 19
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
              "valuePositiveInt" : 635
            },
            {
              "url" : "weekday",
              "valueCode" : "fri"
            },
            {
              "url" : "display",
              "valueString" : "Friday, M-December 19, 1085 MCE"
            }
          ],
          "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mce-calendar-date"
        }
      ]
    }
  },
  "reasonCode" : [
    {
      "coding" : [
        {
          "system" : "http://snomed.info/sct",
          "code" : "85189001",
          "display" : "Acute appendicitis"
        }
      ]
    }
  ],
  "diagnosis" : [
    {
      "condition" : {
        "display" : "Acute appendicitis, confirmed by ultrasound"
      },
      "use" : {
        "coding" : [
          {
            "system" : "http://terminology.hl7.org/CodeSystem/diagnosis-role",
            "code" : "AD",
            "display" : "Admission diagnosis"
          }
        ]
      }
    }
  ],
  "hospitalization" : {
    "dischargeDisposition" : {
      "text" : "Crew Medical Officer performed successful appendectomy with ground guidance. Patient stable post-op, full recovery expected. Demonstrates autonomous medical capability critical for Mars missions."
    }
  }
}

```
