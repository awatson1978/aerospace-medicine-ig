# MR036L Toxicological Assessment Using Grab Sample Container (GSC) - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MR036L Toxicological Assessment Using Grab Sample Container (GSC)**

## Questionnaire: MR036L Toxicological Assessment Using Grab Sample Container (GSC) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr036l-grab-sample-container | *Version*:0.8.2 |
| Active as of 2016-08-15 | *Computable Name*:MR036LGrabSampleContainer |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for Toxicological Assessment Using Grab Sample Containers (JSC 28913). Assesses volatile organic compound (VOC) accumulation in preflight modules/visiting vehicles and in-flight ISS atmosphere via archive GSC samples. 

 
Determine and assess crew exposure to airborne volatile organic contaminants (VOCs) in visiting vehicles and the ISS atmosphere via evacuated Grab Sample Containers (GSCs). 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MR036LGrabSampleContainerQuestionnaire",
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
      "valueString" : "MR036L"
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
          "valueString" : "EHS crewmember collecting the Grab Sample Container sample"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr036l-grab-sample-container",
  "version" : "0.8.2",
  "name" : "MR036LGrabSampleContainer",
  "title" : "MR036L Toxicological Assessment Using Grab Sample Container (GSC)",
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
  "description" : "NASA Medical Requirements Integration Document for Toxicological Assessment Using Grab Sample Containers (JSC 28913). Assesses volatile organic compound (VOC) accumulation in preflight modules/visiting vehicles and in-flight ISS atmosphere via archive GSC samples.",
  "purpose" : "Determine and assess crew exposure to airborne volatile organic contaminants (VOCs) in visiting vehicles and the ISS atmosphere via evacuated Grab Sample Containers (GSCs).",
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
              "valueString" : "MR036L Toxicological Assessment Using Grab Sample Container (GSC)"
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
      "linkId" : "gsc-sampling",
      "text" : "Grab Sample Container Air Collection",
      "type" : "group",
      "item" : [
        {
          "linkId" : "gsc-sampling.hardware",
          "text" : "Sampling Hardware",
          "type" : "choice",
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "gsc",
                "display" : "Grab Sample Container"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "gsc",
                "display" : "Grab Sample Container"
              }
            }
          ]
        },
        {
          "linkId" : "gsc-sampling.container-serial",
          "text" : "GSC Serial Number",
          "type" : "string",
          "required" : true
        },
        {
          "linkId" : "gsc-sampling.location",
          "text" : "ISS Module / Visiting Vehicle Sampled",
          "type" : "string",
          "required" : true
        },
        {
          "linkId" : "gsc-sampling.sample-date",
          "text" : "Collection Date",
          "type" : "date",
          "required" : true
        },
        {
          "linkId" : "gsc-sampling.smac-compliant",
          "text" : "Postflight VOC Analysis Within Spacecraft Maximum Allowable Concentrations (SMACs)",
          "type" : "boolean"
        }
      ]
    }
  ]
}

```
