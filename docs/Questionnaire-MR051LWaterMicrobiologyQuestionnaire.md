# MR051L Microbial Analysis of ISS Water (EHS Water Kit) - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MR051L Microbial Analysis of ISS Water (EHS Water Kit)**

## Questionnaire: MR051L Microbial Analysis of ISS Water (EHS Water Kit) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr051l-water-microbiology | *Version*:0.8.2 |
| Active as of 2017-05-23 | *Computable Name*:MR051LWaterMicrobiology |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for microbial analysis of ISS USOS potable water using the EHS Water Kit (JSC 28913). Detects coliforms and enumerates viable microorganisms across preflight, in-flight, and postflight archive samples. 

 
Evaluate USOS potable water for microbial contaminants (coliform detection and microbial enumeration) via preflight, in-flight, and postflight archive analyses. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MR051LWaterMicrobiologyQuestionnaire",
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
        "code" : "environmental"
      }
    },
    {
      "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-document-number",
      "valueString" : "MR051L"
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
          "valueString" : "EHS crewmember performing water microbial sampling"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr051l-water-microbiology",
  "version" : "0.8.2",
  "name" : "MR051LWaterMicrobiology",
  "title" : "MR051L Microbial Analysis of ISS Water (EHS Water Kit)",
  "status" : "active",
  "date" : "2017-05-23",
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
  "description" : "NASA Medical Requirements Integration Document for microbial analysis of ISS USOS potable water using the EHS Water Kit (JSC 28913). Detects coliforms and enumerates viable microorganisms across preflight, in-flight, and postflight archive samples.",
  "purpose" : "Evaluate USOS potable water for microbial contaminants (coliform detection and microbial enumeration) via preflight, in-flight, and postflight archive analyses.",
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
              "valueString" : "MR051L Microbial Analysis of ISS Water Using the EHS Water Kit"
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
                "code" : "environmental",
                "display" : "Environmental Health"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs",
                "code" : "environmental",
                "display" : "Environmental Health"
              }
            }
          ]
        },
        {
          "linkId" : "overview.flight-duration",
          "text" : "Flight Duration & Crew",
          "type" : "string",
          "readOnly" : true,
          "initial" : [
            {
              "valueString" : ">= 30 days (Every ISS Increment); 1-2 USOS EHS crewmembers trained, 1 performs in-flight"
            }
          ]
        }
      ]
    },
    {
      "linkId" : "water-micro-results",
      "text" : "ISS Water Microbial Analysis",
      "type" : "group",
      "item" : [
        {
          "linkId" : "water-micro-results.hardware",
          "text" : "Sampling Hardware",
          "type" : "choice",
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "ehs-water-kit",
                "display" : "EHS Water Kit"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "ehs-water-kit",
                "display" : "EHS Water Kit"
              }
            }
          ]
        },
        {
          "linkId" : "water-micro-results.sample-date",
          "text" : "Sample Collection Date",
          "type" : "date",
          "required" : true
        },
        {
          "linkId" : "water-micro-results.sample-port",
          "text" : "USOS Potable Water Dispenser / Sample Port",
          "type" : "string",
          "required" : true
        },
        {
          "linkId" : "water-micro-results.coliform-detected",
          "text" : "Coliforms Detected",
          "type" : "boolean",
          "required" : true
        },
        {
          "linkId" : "water-micro-results.bacteria-cfu",
          "text" : "Heterotrophic Bacteria Count (CFU/mL)",
          "type" : "decimal"
        },
        {
          "linkId" : "water-micro-results.archive-returned",
          "text" : "Archive Sample Stowed for Postflight Analysis",
          "type" : "boolean"
        }
      ]
    }
  ]
}

```
