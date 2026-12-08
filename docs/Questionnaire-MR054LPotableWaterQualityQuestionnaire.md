# MR054L ISS Potable Water Quality Monitoring - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MR054L ISS Potable Water Quality Monitoring**

## Questionnaire: MR054L ISS Potable Water Quality Monitoring 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr054l-potable-water-quality | *Version*:0.8.2 |
| Active as of 2017-05-23 | *Computable Name*:MR054LPotableWaterQuality |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for ISS Potable Water Quality Monitoring (JSC 28913). Assesses crew exposure to chemical contaminants and water chemistry parameters in USOS potable water via in-flight analyses and ground analysis of archive samples. 

 
Determine and assess crew exposure to chemical contaminants and water chemistry parameters in USOS ISS potable water across preflight, in-flight, and postflight archive samples. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MR054LPotableWaterQualityQuestionnaire",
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
      "valueString" : "MR054L"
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
          "valueString" : "EHS crewmember performing potable water chemistry sampling"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr054l-potable-water-quality",
  "version" : "0.8.2",
  "name" : "MR054LPotableWaterQuality",
  "title" : "MR054L ISS Potable Water Quality Monitoring",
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
  "description" : "NASA Medical Requirements Integration Document for ISS Potable Water Quality Monitoring (JSC 28913). Assesses crew exposure to chemical contaminants and water chemistry parameters in USOS potable water via in-flight analyses and ground analysis of archive samples.",
  "purpose" : "Determine and assess crew exposure to chemical contaminants and water chemistry parameters in USOS ISS potable water across preflight, in-flight, and postflight archive samples.",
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
              "valueString" : "MR054L ISS Potable Water Quality Monitoring"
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
      "linkId" : "water-chemistry",
      "text" : "Potable Water Chemistry Parameters",
      "type" : "group",
      "item" : [
        {
          "linkId" : "water-chemistry.hardware",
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
          "linkId" : "water-chemistry.sample-date",
          "text" : "Sample Collection Date",
          "type" : "date",
          "required" : true
        },
        {
          "linkId" : "water-chemistry.ph",
          "text" : "Potable Water pH",
          "type" : "decimal"
        },
        {
          "linkId" : "water-chemistry.toc",
          "text" : "Total Organic Carbon (mg/L)",
          "type" : "decimal"
        },
        {
          "linkId" : "water-chemistry.biocide-level",
          "text" : "Iodine / Silver Biocide Residual (mg/L)",
          "type" : "decimal"
        },
        {
          "linkId" : "water-chemistry.within-spec",
          "text" : "Within ISS Potable Water Chemical Specifications",
          "type" : "boolean",
          "required" : true
        }
      ]
    }
  ]
}

```
