# MEDB 7.4 Cognitive Assessment - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MEDB 7.4 Cognitive Assessment**

## Questionnaire: MEDB 7.4 Cognitive Assessment 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-7-4-cognitive-assessment | *Version*:0.8.2 |
| Active as of 2012-05-31 | *Computable Name*:MEDB74CognitiveAssessment |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for Cognitive Assessment using WinSCAT (JSC 28913). Evaluates memory, attention, reasoning, and spatial processing for routine in-flight baseline and contingency events (head injury, CNS DCS, atmosphere contamination, high CO2). 

 
Assess memory, attention, reasoning, and spatial processing via WinSCAT to maintain proficiency, establish an in-flight baseline, and evaluate cognitive impacts of contingency events. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MEDB74CognitiveAssessmentQuestionnaire",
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
        "code" : "space-medicine"
      }
    },
    {
      "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-discipline",
      "valueCoding" : {
        "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs",
        "code" : "behavioral"
      }
    },
    {
      "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-document-number",
      "valueString" : "MEDB 7.4"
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
        },
        {
          "url" : "description",
          "valueString" : "The ISS crewmember completing WinSCAT cognitive assessment"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-7-4-cognitive-assessment",
  "version" : "0.8.2",
  "name" : "MEDB74CognitiveAssessment",
  "title" : "MEDB 7.4 Cognitive Assessment",
  "status" : "active",
  "date" : "2012-05-31",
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
  "description" : "NASA Medical Requirements Integration Document for Cognitive Assessment using WinSCAT (JSC 28913). Evaluates memory, attention, reasoning, and spatial processing for routine in-flight baseline and contingency events (head injury, CNS DCS, atmosphere contamination, high CO2).",
  "purpose" : "Assess memory, attention, reasoning, and spatial processing via WinSCAT to maintain proficiency, establish an in-flight baseline, and evaluate cognitive impacts of contingency events.",
  "copyright" : "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913",
  "item" : [
    {
      "linkId" : "overview",
      "text" : "Medical Requirements Overview",
      "type" : "group",
      "item" : [
        {
          "linkId" : "overview.mrid-number",
          "text" : "MRID Number and Title",
          "type" : "string",
          "readOnly" : true,
          "initial" : [
            {
              "valueString" : "MEDB 7.4 Cognitive Assessment"
            }
          ]
        },
        {
          "linkId" : "overview.sponsor",
          "text" : "Sponsor",
          "type" : "choice",
          "required" : true,
          "readOnly" : true,
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-sponsor-cs",
                "code" : "space-medicine",
                "display" : "Space Medicine"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-sponsor-cs",
                "code" : "space-medicine",
                "display" : "Space Medicine"
              }
            }
          ]
        },
        {
          "linkId" : "overview.discipline",
          "text" : "Discipline",
          "type" : "choice",
          "required" : true,
          "readOnly" : true,
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs",
                "code" : "behavioral",
                "display" : "Behavior and Performance"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs",
                "code" : "behavioral",
                "display" : "Behavior and Performance"
              }
            }
          ]
        },
        {
          "linkId" : "overview.flight-duration",
          "text" : "Flight Duration & Schedule",
          "type" : "string",
          "readOnly" : true,
          "initial" : [
            {
              "valueString" : ">= 30 days; WinSCAT training at L-390 d (60 min), L-330 d (45 min), L-270 d (30 min); regular in-flight baseline & contingency"
            }
          ]
        }
      ]
    },
    {
      "linkId" : "preflight-training",
      "text" : "Preflight WinSCAT Familiarization (3 Sessions)",
      "type" : "group",
      "item" : [
        {
          "linkId" : "preflight-training.session-1-l390",
          "text" : "Session 1 Completed (L-390 d +/- 20 d, 60 min)",
          "type" : "boolean"
        },
        {
          "linkId" : "preflight-training.session-2-l330",
          "text" : "Session 2 Completed (L-330 d +/- 20 d, 45 min)",
          "type" : "boolean"
        },
        {
          "linkId" : "preflight-training.session-3-l270",
          "text" : "Session 3 Completed (L-270 d +/- 20 d, 30 min)",
          "type" : "boolean"
        }
      ]
    },
    {
      "linkId" : "cognitive-assessment",
      "text" : "WinSCAT Cognitive Assessment Results",
      "type" : "group",
      "item" : [
        {
          "linkId" : "cognitive-assessment.indication",
          "text" : "Assessment Indication",
          "type" : "choice",
          "required" : true,
          "answerOption" : [
            {
              "valueString" : "Routine Baseline"
            },
            {
              "valueString" : "Head Injury"
            },
            {
              "valueString" : "CNS Decompression Sickness"
            },
            {
              "valueString" : "Atmosphere Contamination / High CO2"
            },
            {
              "valueString" : "Perceived Change in Cognitive Function"
            }
          ]
        },
        {
          "linkId" : "cognitive-assessment.memory-status",
          "text" : "Memory Domain (vs. Personal Baseline)",
          "type" : "choice",
          "answerOption" : [
            {
              "valueString" : "Within Baseline"
            },
            {
              "valueString" : "Below Baseline - Review with Flight Surgeon"
            }
          ]
        },
        {
          "linkId" : "cognitive-assessment.attention-status",
          "text" : "Attention Domain (vs. Personal Baseline)",
          "type" : "choice",
          "answerOption" : [
            {
              "valueString" : "Within Baseline"
            },
            {
              "valueString" : "Below Baseline - Review with Flight Surgeon"
            }
          ]
        },
        {
          "linkId" : "cognitive-assessment.reasoning-status",
          "text" : "Reasoning & Spatial Processing Domain (vs. Personal Baseline)",
          "type" : "choice",
          "answerOption" : [
            {
              "valueString" : "Within Baseline"
            },
            {
              "valueString" : "Below Baseline - Review with Flight Surgeon"
            }
          ]
        }
      ]
    }
  ]
}

```
