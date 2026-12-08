# MR092L In-flight Radiation Monitoring with Rad Detector - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MR092L In-flight Radiation Monitoring with Rad Detector**

## Questionnaire: MR092L In-flight Radiation Monitoring with Rad Detector 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr092l-rad-detector | *Version*:0.8.2 |
| Active as of 2017-06-05 | *Computable Name*:MR092LRadDetector |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for in-flight radiation monitoring using the Radiation Assessment Detector (Rad Detector) for long duration flights. Measures charged particle and neutron fluxes as a function of time, energy, and direction internal to ISS. 

 
Monitor crew radiation exposure and perform risk assessment by measuring charged particle and neutron fluxes as a function of time, energy, and direction internal to ISS. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MR092LRadDetectorQuestionnaire",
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
      "valueString" : "MR092L"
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
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr092l-rad-detector",
  "version" : "0.8.2",
  "name" : "MR092LRadDetector",
  "title" : "MR092L In-flight Radiation Monitoring with Rad Detector",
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
  "description" : "NASA Medical Requirements Integration Document for in-flight radiation monitoring using the Radiation Assessment Detector (Rad Detector) for long duration flights. Measures charged particle and neutron fluxes as a function of time, energy, and direction internal to ISS.",
  "purpose" : "Monitor crew radiation exposure and perform risk assessment by measuring charged particle and neutron fluxes as a function of time, energy, and direction internal to ISS.",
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
              "valueString" : "MR092L In-flight Radiation Monitoring with Radiation Assessment Detector (Rad Detector) for Long Duration Flights"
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
      "text" : "In-Flight Rad Detector Operations",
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
                "code" : "rad-detector",
                "display" : "Radiation Assessment Detector (Rad Detector)"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "rad-detector",
                "display" : "Radiation Assessment Detector (Rad Detector)"
              }
            }
          ]
        },
        {
          "linkId" : "inflight-operations.relocation-location",
          "text" : "ISS Module / Relocation Site",
          "type" : "string",
          "required" : true
        },
        {
          "linkId" : "inflight-operations.relocation-date",
          "text" : "Monthly Relocation Date",
          "type" : "date"
        },
        {
          "linkId" : "inflight-operations.dose-rate",
          "text" : "Measured Dose Equivalent Rate (mSv/day)",
          "type" : "decimal"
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
