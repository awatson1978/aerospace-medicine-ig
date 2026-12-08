# MR093L In-flight Radiation Monitoring with IV-TEPC - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MR093L In-flight Radiation Monitoring with IV-TEPC**

## Questionnaire: MR093L In-flight Radiation Monitoring with IV-TEPC 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr093l-iv-tepc | *Version*:0.8.2 |
| Active as of 2017-06-05 | *Computable Name*:MR093LIVTEPC |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for in-flight radiation monitoring using the Intravehicular Tissue Equivalent Proportional Counter (IV-TEPC) for long duration flights. Collects lineal energy (y) spectra converted by SRAG to LET spectra and absorbed dose. 

 
Collect tissue-cell level lineal energy (y) spectra and absorbed dose using IV-TEPC to document crew radiation exposure, perform risk assessment, and support radiation contingency operations. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MR093LIVTEPCQuestionnaire",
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
        "code" : "radiation"
      }
    },
    {
      "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-document-number",
      "valueString" : "MR093L"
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
          "valueString" : "Designated crewmember operator"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr093l-iv-tepc",
  "version" : "0.8.2",
  "name" : "MR093LIVTEPC",
  "title" : "MR093L In-flight Radiation Monitoring with IV-TEPC",
  "status" : "active",
  "date" : "2017-06-05",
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
  "description" : "NASA Medical Requirements Integration Document for in-flight radiation monitoring using the Intravehicular Tissue Equivalent Proportional Counter (IV-TEPC) for long duration flights. Collects lineal energy (y) spectra converted by SRAG to LET spectra and absorbed dose.",
  "purpose" : "Collect tissue-cell level lineal energy (y) spectra and absorbed dose using IV-TEPC to document crew radiation exposure, perform risk assessment, and support radiation contingency operations.",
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
              "valueString" : "MR093L In-flight Radiation Monitoring with Intravehicular Tissue Equivalent Proportional Counter (IV-TEPC) for Long Duration Flights"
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
                "code" : "radiation",
                "display" : "Radiation"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs",
                "code" : "radiation",
                "display" : "Radiation"
              }
            }
          ]
        },
        {
          "linkId" : "overview.flight-duration",
          "text" : "Flight Duration",
          "type" : "string",
          "readOnly" : true,
          "initial" : [
            {
              "valueString" : ">= 30 days (Every ISS Increment)"
            }
          ]
        }
      ]
    },
    {
      "linkId" : "preflight-training",
      "text" : "Preflight Training (EHS Radiation Operations)",
      "type" : "group",
      "item" : [
        {
          "linkId" : "preflight-training.schedule",
          "text" : "Training Schedule",
          "type" : "string",
          "readOnly" : true,
          "initial" : [
            {
              "valueString" : "EHS Radiation Operations (45 min), NLT L-19 months"
            }
          ]
        },
        {
          "linkId" : "preflight-training.completed",
          "text" : "EHS Radiation Operations Training Completed",
          "type" : "boolean",
          "required" : true
        }
      ]
    },
    {
      "linkId" : "inflight-operations",
      "text" : "In-Flight IV-TEPC Telemetry & Spectra",
      "type" : "group",
      "item" : [
        {
          "linkId" : "inflight-operations.hardware",
          "text" : "Detector Hardware",
          "type" : "choice",
          "required" : true,
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "iv-tepc",
                "display" : "Intravehicular TEPC"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "iv-tepc",
                "display" : "Intravehicular TEPC"
              }
            }
          ]
        },
        {
          "linkId" : "inflight-operations.module-location",
          "text" : "ISS Module Location",
          "type" : "string",
          "required" : true
        },
        {
          "linkId" : "inflight-operations.absorbed-dose",
          "text" : "Absorbed Dose (mGy)",
          "type" : "decimal"
        },
        {
          "linkId" : "inflight-operations.let-conversion-completed",
          "text" : "SRAG Lineal Energy (y) to LET Spectra Correction Completed",
          "type" : "boolean"
        },
        {
          "linkId" : "inflight-operations.contingency-alarm",
          "text" : "Onboard Contingency Radiation Alarm Triggered",
          "type" : "boolean",
          "required" : true
        }
      ]
    },
    {
      "linkId" : "data-delivery",
      "text" : "Data Delivery & SRAG Archive",
      "type" : "group",
      "item" : [
        {
          "linkId" : "data-delivery.archive",
          "text" : "Archive System",
          "type" : "choice",
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-data-archive-cs",
                "code" : "areas",
                "display" : "Astronaut Radiation Exposure Assessment System"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-data-archive-cs",
                "code" : "areas",
                "display" : "Astronaut Radiation Exposure Assessment System"
              }
            }
          ]
        },
        {
          "linkId" : "data-delivery.rho-report-delivered",
          "text" : "Post-Expedition Comprehensive Report Delivered to RHO",
          "type" : "boolean"
        }
      ]
    }
  ]
}

```
