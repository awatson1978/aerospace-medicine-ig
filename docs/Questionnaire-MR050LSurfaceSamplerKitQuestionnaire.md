# MR050L Microbial Analysis of ISS Surfaces (Surface Sampler Kit) - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MR050L Microbial Analysis of ISS Surfaces (Surface Sampler Kit)**

## Questionnaire: MR050L Microbial Analysis of ISS Surfaces (Surface Sampler Kit) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr050l-surface-sampler-kit | *Version*:0.8.2 |
| Active as of 2017-05-23 | *Computable Name*:MR050LSurfaceSamplerKit |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for Microbial Analysis of ISS Surfaces Using the Surface Sampler Packet Assembly (JSC 28913). Evaluates interior USOS surfaces for microbial contaminants across preflight, in-flight, and postflight archive samples. 

 
Evaluate interior surfaces within the US On-Orbit Segment (USOS) habitable environment of ISS for microbial contaminants via preflight, in-flight, and postflight archive analyses. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MR050LSurfaceSamplerKitQuestionnaire",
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
      "valueString" : "MR050L"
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
          "valueString" : "USOS EHS crewmember performing surface microbial sampling"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr050l-surface-sampler-kit",
  "version" : "0.8.2",
  "name" : "MR050LSurfaceSamplerKit",
  "title" : "MR050L Microbial Analysis of ISS Surfaces (Surface Sampler Kit)",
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
  "description" : "NASA Medical Requirements Integration Document for Microbial Analysis of ISS Surfaces Using the Surface Sampler Packet Assembly (JSC 28913). Evaluates interior USOS surfaces for microbial contaminants across preflight, in-flight, and postflight archive samples.",
  "purpose" : "Evaluate interior surfaces within the US On-Orbit Segment (USOS) habitable environment of ISS for microbial contaminants via preflight, in-flight, and postflight archive analyses.",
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
              "valueString" : "MR050L Microbial Analysis of ISS Surfaces Using the Surface Sampler Packet Assembly"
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
      "linkId" : "surface-sampling",
      "text" : "ISS Surface Microbial Analysis (SSK)",
      "type" : "group",
      "item" : [
        {
          "linkId" : "surface-sampling.hardware",
          "text" : "Sampling Hardware",
          "type" : "choice",
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "surface-swab-kit",
                "display" : "Surface Swab Collection Kit"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "surface-swab-kit",
                "display" : "Surface Swab Collection Kit"
              }
            }
          ]
        },
        {
          "linkId" : "surface-sampling.site",
          "text" : "USOS Interior Surface Site Sampled",
          "type" : "string",
          "required" : true
        },
        {
          "linkId" : "surface-sampling.bacteria-cfu",
          "text" : "Surface Bacteria Count (CFU/100cm2)",
          "type" : "decimal"
        },
        {
          "linkId" : "surface-sampling.fungi-cfu",
          "text" : "Surface Fungi Count (CFU/100cm2)",
          "type" : "decimal"
        },
        {
          "linkId" : "surface-sampling.archive-returned",
          "text" : "Archive Swab Returned for Postflight Identification",
          "type" : "boolean"
        }
      ]
    }
  ]
}

```
