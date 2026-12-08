# MEDB 5.2 On-Orbit Strength & Conditioning Monitoring - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MEDB 5.2 On-Orbit Strength & Conditioning Monitoring**

## Questionnaire: MEDB 5.2 On-Orbit Strength & Conditioning Monitoring 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-5-2-on-orbit-strength-conditioning | *Version*:0.8.2 |
| Active as of 2013-12-19 | *Computable Name*:MEDB52OnOrbitStrengthConditioning |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for On-Orbit Strength and Conditioning Monitoring (JSC 28913 / MR082L). Records exercise prescriptions and in-flight adherence across T2, CEVIS, and ARED hardware with biweekly reports to the crew surgeon. 

 
Record prescribed in-flight exercise programs and evaluate adherence and countermeasure effectiveness across T2, CEVIS, and ARED hardware. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MEDB52OnOrbitStrengthConditioningQuestionnaire",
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
      "valueString" : "MEDB 5.2"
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
          "valueString" : "The ISS crewmember performing on-orbit exercise countermeasures"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-5-2-on-orbit-strength-conditioning",
  "version" : "0.8.2",
  "name" : "MEDB52OnOrbitStrengthConditioning",
  "title" : "MEDB 5.2 On-Orbit Strength & Conditioning Monitoring",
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
  "description" : "NASA Medical Requirements Integration Document for On-Orbit Strength and Conditioning Monitoring (JSC 28913 / MR082L). Records exercise prescriptions and in-flight adherence across T2, CEVIS, and ARED hardware with biweekly reports to the crew surgeon.",
  "purpose" : "Record prescribed in-flight exercise programs and evaluate adherence and countermeasure effectiveness across T2, CEVIS, and ARED hardware.",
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
              "valueString" : "MEDB 5.2 On-Orbit Strength & Conditioning Monitoring"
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
          "text" : "Flight Duration & Reporting",
          "type" : "string",
          "readOnly" : true,
          "initial" : [
            {
              "valueString" : ">= 30 days (Every Expedition); biweekly crew surgeon reports and post-expedition summary"
            }
          ]
        }
      ]
    },
    {
      "linkId" : "preflight-training",
      "text" : "Preflight CMS Hardware Training",
      "type" : "group",
      "item" : [
        {
          "linkId" : "preflight-training.ared-ops",
          "text" : "CMS ARED Operations & Physical Training Completed",
          "type" : "boolean"
        },
        {
          "linkId" : "preflight-training.cevis-t2-ops",
          "text" : "CMS CEVIS, T2, and PFE Operations Completed",
          "type" : "boolean"
        }
      ]
    },
    {
      "linkId" : "inflight-monitoring",
      "text" : "In-Flight Exercise Monitoring",
      "type" : "group",
      "item" : [
        {
          "linkId" : "inflight-monitoring.sessions-per-week",
          "text" : "Training Sessions per Week (All Modalities)",
          "type" : "integer",
          "required" : true
        },
        {
          "linkId" : "inflight-monitoring.hardware",
          "text" : "Exercise Countermeasure Hardware Used",
          "type" : "choice",
          "repeats" : true,
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "t2-treadmill",
                "display" : "T2 Treadmill"
              }
            },
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "cevis",
                "display" : "Cycle Ergometer with Vibration Isolation"
              }
            },
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "ared",
                "display" : "Advanced Resistive Exercise Device"
              }
            }
          ]
        },
        {
          "linkId" : "inflight-monitoring.t2-summary",
          "text" : "T2 Summary (Speed, Subject Loading, HR, Duration, Ground Reaction Forces)",
          "type" : "text"
        },
        {
          "linkId" : "inflight-monitoring.cevis-summary",
          "text" : "CEVIS Summary (Work Rate W, Pedaling Speed, HR, Duration, Arm Cycle)",
          "type" : "text"
        },
        {
          "linkId" : "inflight-monitoring.ared-summary",
          "text" : "ARED Summary (Exercises, Prescribed vs. Dialed Load, Sets, Reps, GRF)",
          "type" : "text"
        },
        {
          "linkId" : "inflight-monitoring.biweekly-report-delivered",
          "text" : "Biweekly Exercise Report Delivered to Crew Surgeon",
          "type" : "boolean"
        }
      ]
    }
  ]
}

```
