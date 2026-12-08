# MEDB 5.1 Functional Fitness Assessments - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MEDB 5.1 Functional Fitness Assessments**

## Questionnaire: MEDB 5.1 Functional Fitness Assessments 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-5-1-functional-fitness | *Version*:0.8.2 |
| Active as of 2013-12-19 | *Computable Name*:MEDB51FunctionalFitness |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for pre- and postflight Functional Fitness Assessments (JSC 28913 / MR078L). Assesses skeletal muscle strength, endurance, flexibility, agility, balance, and hand grip to guide physical training and evaluate countermeasure response. 

 
Assess physical fitness pre- and postflight (Sit & Reach, Bench Press, Cone Agility, Push-ups, Crunches, Single Leg Stand, Pull-ups, Leg Press, Hand Grip) to guide individual training and evaluate countermeasure response. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MEDB51FunctionalFitnessQuestionnaire",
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
      "valueString" : "MEDB 5.1"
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
          "valueString" : "The astronaut/crewmember undergoing functional fitness assessment"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-5-1-functional-fitness",
  "version" : "0.8.2",
  "name" : "MEDB51FunctionalFitness",
  "title" : "MEDB 5.1 Functional Fitness Assessments",
  "status" : "active",
  "date" : "2013-12-19",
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
  "description" : "NASA Medical Requirements Integration Document for pre- and postflight Functional Fitness Assessments (JSC 28913 / MR078L). Assesses skeletal muscle strength, endurance, flexibility, agility, balance, and hand grip to guide physical training and evaluate countermeasure response.",
  "purpose" : "Assess physical fitness pre- and postflight (Sit & Reach, Bench Press, Cone Agility, Push-ups, Crunches, Single Leg Stand, Pull-ups, Leg Press, Hand Grip) to guide individual training and evaluate countermeasure response.",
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
              "valueString" : "MEDB 5.1 Functional Fitness Assessments"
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
                "code" : "medical-operations",
                "display" : "Medical Operations"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-sponsor-cs",
                "code" : "medical-operations",
                "display" : "Medical Operations"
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
        },
        {
          "linkId" : "overview.flight-duration",
          "text" : "Flight Duration & Schedule",
          "type" : "string",
          "readOnly" : true,
          "initial" : [
            {
              "valueString" : ">= 30 days; 60 min twice preflight (L-9/6 m, L-90/30 d) and twice postflight"
            }
          ]
        }
      ]
    },
    {
      "linkId" : "assessment-context",
      "text" : "Assessment Context",
      "type" : "group",
      "item" : [
        {
          "linkId" : "assessment-context.phase",
          "text" : "Assessment Phase",
          "type" : "choice",
          "required" : true,
          "answerOption" : [
            {
              "valueString" : "Preflight L-9/6 m"
            },
            {
              "valueString" : "Preflight L-90/30 d"
            },
            {
              "valueString" : "Postflight Session 1"
            },
            {
              "valueString" : "Postflight Session 2"
            }
          ]
        },
        {
          "linkId" : "assessment-context.date",
          "text" : "Assessment Date",
          "type" : "date",
          "required" : true
        }
      ]
    },
    {
      "linkId" : "functional-fitness-results",
      "text" : "Functional Fitness Battery Results",
      "type" : "group",
      "item" : [
        {
          "linkId" : "functional-fitness-results.sit-and-reach",
          "text" : "Sit and Reach (cm)",
          "type" : "decimal"
        },
        {
          "linkId" : "functional-fitness-results.bench-press",
          "text" : "Bench Press (kg)",
          "type" : "decimal"
        },
        {
          "linkId" : "functional-fitness-results.leg-press",
          "text" : "Leg Press (kg)",
          "type" : "decimal"
        },
        {
          "linkId" : "functional-fitness-results.cone-agility",
          "text" : "Cone Agility Test Time (s)",
          "type" : "decimal"
        },
        {
          "linkId" : "functional-fitness-results.push-ups",
          "text" : "Push-ups (repetitions)",
          "type" : "integer"
        },
        {
          "linkId" : "functional-fitness-results.crunches",
          "text" : "Crunches (repetitions)",
          "type" : "integer"
        },
        {
          "linkId" : "functional-fitness-results.pull-ups",
          "text" : "Pull-ups (repetitions)",
          "type" : "integer"
        },
        {
          "linkId" : "functional-fitness-results.single-leg-stand",
          "text" : "Single Leg Stand Test Duration (s)",
          "type" : "decimal"
        },
        {
          "linkId" : "functional-fitness-results.grip-right",
          "code" : [
            {
              "system" : "http://loinc.org",
              "code" : "83174-3",
              "display" : "Grip strength Hand - right Dynamometer"
            }
          ],
          "text" : "Right Hand Grip Strength (kg)",
          "type" : "decimal"
        },
        {
          "linkId" : "functional-fitness-results.grip-left",
          "code" : [
            {
              "system" : "http://loinc.org",
              "code" : "83173-5",
              "display" : "Grip strength Hand - left Dynamometer"
            }
          ],
          "text" : "Left Hand Grip Strength (kg)",
          "type" : "decimal"
        }
      ]
    }
  ]
}

```
