# MR008L Toxicological Assessment Using CSA-CP - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MR008L Toxicological Assessment Using CSA-CP**

## Questionnaire: MR008L Toxicological Assessment Using CSA-CP 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr008l-csa-cp | *Version*:0.8.2 |
| Active as of 2016-08-15 | *Computable Name*:MR008LCSACP |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for Toxicological Assessment Using Compound Specific Analyzer-Combustion Products (CSA-CP) aboard ISS (JSC 28913). Detects and quantifies CO, HCl, and HCN following suspected/confirmed pyrolysis events and guides PPE donning/doffing. 

 
Detect and quantify combustion products (CO, HCl, HCN) in ISS air following suspected or confirmed pyrolysis events and guide crew PPE donning and doffing. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MR008LCSACPQuestionnaire",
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
      "valueString" : "MR008L"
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
          "valueString" : "EHS crewmember operating the CSA-CP"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr008l-csa-cp",
  "version" : "0.8.2",
  "name" : "MR008LCSACP",
  "title" : "MR008L Toxicological Assessment Using CSA-CP",
  "status" : "active",
  "date" : "2016-08-15",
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
  "description" : "NASA Medical Requirements Integration Document for Toxicological Assessment Using Compound Specific Analyzer-Combustion Products (CSA-CP) aboard ISS (JSC 28913). Detects and quantifies CO, HCl, and HCN following suspected/confirmed pyrolysis events and guides PPE donning/doffing.",
  "purpose" : "Detect and quantify combustion products (CO, HCl, HCN) in ISS air following suspected or confirmed pyrolysis events and guide crew PPE donning and doffing.",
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
              "valueString" : "MR008L Toxicological Assessment Using Compound Specific Analyzer-Combustion Products (CSA-CP)"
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
        }
      ]
    },
    {
      "linkId" : "csa-cp-measurements",
      "text" : "CSA-CP Combustion Product Measurements",
      "type" : "group",
      "item" : [
        {
          "linkId" : "csa-cp-measurements.hardware",
          "text" : "Analyzer Hardware",
          "type" : "choice",
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "csa-cp",
                "display" : "Compound Specific Analyzer - Combustion Products"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "csa-cp",
                "display" : "Compound Specific Analyzer - Combustion Products"
              }
            }
          ]
        },
        {
          "linkId" : "csa-cp-measurements.module",
          "text" : "ISS Module Sampled",
          "type" : "string",
          "required" : true
        },
        {
          "linkId" : "csa-cp-measurements.co-ppm",
          "text" : "Carbon Monoxide (CO) Concentration (ppm)",
          "type" : "decimal"
        },
        {
          "linkId" : "csa-cp-measurements.hcl-ppm",
          "text" : "Hydrogen Chloride (HCl) Concentration (ppm)",
          "type" : "decimal"
        },
        {
          "linkId" : "csa-cp-measurements.hcn-ppm",
          "text" : "Hydrogen Cyanide (HCN) Concentration (ppm)",
          "type" : "decimal"
        },
        {
          "linkId" : "csa-cp-measurements.ppe-guidance",
          "text" : "PPE Donning/Doffing Guidance Issued",
          "type" : "boolean"
        }
      ]
    }
  ]
}

```
