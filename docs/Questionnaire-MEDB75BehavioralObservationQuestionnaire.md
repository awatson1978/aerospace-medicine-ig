# MEDB 7.5 Behavioral Observation of Training - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MEDB 7.5 Behavioral Observation of Training**

## Questionnaire: MEDB 7.5 Behavioral Observation of Training 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-7-5-behavioral-observation-training | *Version*:0.8.2 |
| Active as of 2012-05-31 | *Computable Name*:MEDB75BehavioralObservation |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for Behavioral Observation of Training (JSC 28913). Documents BHP specialist observations of preflight field training and simulations to optimize individual behavior and team performance and establish in-flight consultation baselines. 

 
Collect behavioral observations of preflight training events (field training, simulations) to provide preflight consultation and establish baseline data for in-flight crew support. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MEDB75BehavioralObservationQuestionnaire",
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
      "valueString" : "MEDB 7.5"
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
          "valueString" : "The ISS crewmember observed during preflight training"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-7-5-behavioral-observation-training",
  "version" : "0.8.2",
  "name" : "MEDB75BehavioralObservation",
  "title" : "MEDB 7.5 Behavioral Observation of Training",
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
  "description" : "NASA Medical Requirements Integration Document for Behavioral Observation of Training (JSC 28913). Documents BHP specialist observations of preflight field training and simulations to optimize individual behavior and team performance and establish in-flight consultation baselines.",
  "purpose" : "Collect behavioral observations of preflight training events (field training, simulations) to provide preflight consultation and establish baseline data for in-flight crew support.",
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
              "valueString" : "MEDB 7.5 Behavioral Observation of Training"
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
              "valueString" : ">= 30 days; at least two training events observed between crew assignment and launch"
            }
          ]
        }
      ]
    },
    {
      "linkId" : "training-observation",
      "text" : "Preflight Training Event Observation",
      "type" : "group",
      "item" : [
        {
          "linkId" : "training-observation.event-type",
          "text" : "Training Event Type",
          "type" : "choice",
          "required" : true,
          "answerOption" : [
            {
              "valueString" : "Field Training (e.g., NOLS / CAVES / Analog)"
            },
            {
              "valueString" : "Integrated Mission Simulation"
            },
            {
              "valueString" : "Other Crew Training Event"
            }
          ]
        },
        {
          "linkId" : "training-observation.event-date",
          "text" : "Observation Date",
          "type" : "date",
          "required" : true
        },
        {
          "linkId" : "training-observation.self-peer-feedback",
          "text" : "Self-Report and Peer Feedback Collected",
          "type" : "boolean"
        },
        {
          "linkId" : "training-observation.consultation-notes",
          "text" : "BHP Specialist Consultation & Team Performance Recommendations",
          "type" : "text"
        }
      ]
    }
  ]
}

```
