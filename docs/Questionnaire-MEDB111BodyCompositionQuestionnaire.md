# MEDB 1.11 Bone Densitometry - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MEDB 1.11 Bone Densitometry**

## Questionnaire: MEDB 1.11 Bone Densitometry 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-1-11-body-composition | *Version*:0.8.2 |
| Active as of 1969-12-31 | *Computable Name*:MEDB111BodyComposition |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for body composition assessment using DEXA. 

 
To assess body composition including bone mineral density, lean mass, and fat mass using DEXA. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MEDB111BodyCompositionQuestionnaire",
  "meta" : {
    "source" : "https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12",
    "profile" : [
      "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-questionnaire"
    ]
  },
  "extension" : [
    {
      "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-sponsor",
      "valueCoding" : {
        "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-sponsor-cs",
        "code" : "medical-operations"
      }
    },
    {
      "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-discipline",
      "valueCoding" : {
        "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs",
        "code" : "bone-muscle-exercise"
      }
    },
    {
      "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-document-number",
      "valueString" : "MEDB 1.11"
    },
    {
      "extension" : [
        {
          "url" : "name",
          "valueCoding" : {
            "system" : "http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext",
            "code" : "patient"
          }
        },
        {
          "url" : "type",
          "valueCode" : "Patient"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-1-11-body-composition",
  "version" : "0.8.2",
  "name" : "MEDB111BodyComposition",
  "title" : "MEDB 1.11 Bone Densitometry",
  "status" : "active",
  "date" : "2012",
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
  "description" : "NASA Medical Requirements Integration Document for body composition assessment using DEXA.",
  "purpose" : "To assess body composition including bone mineral density, lean mass, and fat mass using DEXA.",
  "copyright" : "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913",
  "item" : [
    {
      "linkId" : "overview",
      "text" : "Medical Requirements Overview",
      "type" : "group",
      "item" : [
        {
          "linkId" : "overview.mrid-number",
          "text" : "MRID Number",
          "type" : "string",
          "readOnly" : true,
          "initial" : [
            {
              "valueString" : "MEDB 1.11 Body Composition Assessment"
            }
          ]
        },
        {
          "linkId" : "overview.sponsor",
          "text" : "Sponsor",
          "type" : "choice",
          "readOnly" : true,
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-sponsor-cs",
                "code" : "exercise-physiology",
                "display" : "Exercise Physiology and Countermeasures"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-sponsor-cs",
                "code" : "exercise-physiology",
                "display" : "Exercise Physiology and Countermeasures"
              }
            }
          ]
        },
        {
          "linkId" : "overview.discipline",
          "text" : "Discipline",
          "type" : "choice",
          "readOnly" : true,
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs",
                "code" : "bone-muscle-exercise",
                "display" : "Bone, Muscle & Exercise"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs",
                "code" : "bone-muscle-exercise",
                "display" : "Bone, Muscle & Exercise"
              }
            }
          ]
        }
      ]
    },
    {
      "linkId" : "preflight-activities",
      "text" : "Preflight Activities",
      "type" : "group",
      "item" : [
        {
          "linkId" : "preflight-activities.schedule",
          "text" : "Schedule",
          "type" : "string",
          "initial" : [
            {
              "valueString" : "L-180 to L-60 days"
            }
          ]
        },
        {
          "linkId" : "preflight-activities.scan-date",
          "text" : "DEXA Scan Date",
          "type" : "date"
        },
        {
          "linkId" : "preflight-activities.scan-completed",
          "text" : "Scan Completed",
          "type" : "boolean"
        }
      ]
    },
    {
      "linkId" : "preflight-dexa-results",
      "text" : "Preflight DEXA Results",
      "type" : "group",
      "item" : [
        {
          "linkId" : "preflight-dexa-results.total-bmd",
          "code" : [
            {
              "system" : "http://loinc.org",
              "code" : "46383-6",
              "display" : "DXA Bone [Mass/Area] Bone density"
            }
          ],
          "text" : "Total Body BMD (g/cm²)",
          "type" : "decimal"
        },
        {
          "linkId" : "preflight-dexa-results.spine-bmd",
          "code" : [
            {
              "system" : "http://loinc.org",
              "code" : "24966-4",
              "display" : "DXA Lumbar spine [Mass/Area] Bone density"
            }
          ],
          "text" : "Lumbar Spine BMD (g/cm²)",
          "type" : "decimal"
        },
        {
          "linkId" : "preflight-dexa-results.hip-bmd",
          "code" : [
            {
              "system" : "http://loinc.org",
              "code" : "24701-5",
              "display" : "DXA Femur [Mass/Area] Bone density"
            }
          ],
          "text" : "Total Hip BMD (g/cm²)",
          "type" : "decimal"
        },
        {
          "linkId" : "preflight-dexa-results.total-lean-mass",
          "text" : "Total Lean Mass (kg)",
          "type" : "decimal"
        },
        {
          "linkId" : "preflight-dexa-results.total-fat-mass",
          "code" : [
            {
              "system" : "http://loinc.org",
              "code" : "73708-0",
              "display" : "Body fat [Mass] Calculated"
            }
          ],
          "text" : "Total Fat Mass (kg)",
          "type" : "decimal"
        },
        {
          "linkId" : "preflight-dexa-results.body-fat-percentage",
          "code" : [
            {
              "system" : "http://loinc.org",
              "code" : "41982-0",
              "display" : "Percentage of body fat Measured"
            }
          ],
          "text" : "Body Fat Percentage (%)",
          "type" : "decimal"
        }
      ]
    },
    {
      "linkId" : "postflight-activities",
      "text" : "Postflight Activities",
      "type" : "group",
      "item" : [
        {
          "linkId" : "postflight-activities.schedule",
          "text" : "Schedule",
          "type" : "string",
          "initial" : [
            {
              "valueString" : "R+5 to R+14 days, R+180 days, R+365 days"
            }
          ]
        },
        {
          "linkId" : "postflight-activities.scan-date",
          "text" : "Postflight Scan Date",
          "type" : "date"
        }
      ]
    },
    {
      "linkId" : "postflight-dexa-results",
      "text" : "Postflight DEXA Results",
      "type" : "group",
      "item" : [
        {
          "linkId" : "postflight-dexa-results.spine-bmd",
          "text" : "Lumbar Spine BMD (g/cm²)",
          "type" : "decimal"
        },
        {
          "linkId" : "postflight-dexa-results.hip-bmd",
          "text" : "Total Hip BMD (g/cm²)",
          "type" : "decimal"
        },
        {
          "linkId" : "postflight-dexa-results.bmd-change-spine",
          "text" : "BMD Change - Spine (%)",
          "type" : "decimal"
        },
        {
          "linkId" : "postflight-dexa-results.bmd-change-hip",
          "text" : "BMD Change - Hip (%)",
          "type" : "decimal"
        },
        {
          "linkId" : "postflight-dexa-results.bone-loss-assessment",
          "text" : "Bone Loss Assessment",
          "type" : "choice",
          "answerOption" : [
            {
              "valueString" : "Within expected range"
            },
            {
              "valueString" : "Elevated"
            },
            {
              "valueString" : "Significant"
            }
          ]
        }
      ]
    },
    {
      "linkId" : "data-delivery",
      "text" : "Data Delivery",
      "type" : "group",
      "item" : [
        {
          "linkId" : "data-delivery.archive",
          "text" : "Data Archive",
          "type" : "choice",
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-data-archive-cs",
                "code" : "mmis",
                "display" : "Medical Mission Information System"
              }
            }
          ]
        }
      ]
    }
  ]
}

```
