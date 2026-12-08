# MR022S Shuttle Environmental Microbiology - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MR022S Shuttle Environmental Microbiology**

## Questionnaire: MR022S Shuttle Environmental Microbiology 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr022s-shuttle-microbiology | *Version*:0.8.2 |
| Active as of 2001-08-21 | *Computable Name*:MR022SShuttleMicrobiology |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for Shuttle Environmental Microbiology (JSC 28913 / SM-FI-038, <30 days). Quantifies and identifies bacteria and fungi in Shuttle Orbiter air, surfaces, potable water, and food preflight (L-15 to L-10 d) and postflight. 

 
Ensure a microbiologically safe environment aboard the Space Shuttle Orbiter via preflight (L-15 to L-10 d) and postflight sampling of air, surfaces, potable water, and food. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MR022SShuttleMicrobiologyQuestionnaire",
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
      "valueString" : "MR022S"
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
          "valueString" : "Mission / vehicle context (no crew time required; performed by JSC/KSC microbiology personnel)"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr022s-shuttle-microbiology",
  "version" : "0.8.2",
  "name" : "MR022SShuttleMicrobiology",
  "title" : "MR022S Shuttle Environmental Microbiology",
  "status" : "active",
  "date" : "2001-08-21",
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
  "description" : "NASA Medical Requirements Integration Document for Shuttle Environmental Microbiology (JSC 28913 / SM-FI-038, <30 days). Quantifies and identifies bacteria and fungi in Shuttle Orbiter air, surfaces, potable water, and food preflight (L-15 to L-10 d) and postflight.",
  "purpose" : "Ensure a microbiologically safe environment aboard the Space Shuttle Orbiter via preflight (L-15 to L-10 d) and postflight sampling of air, surfaces, potable water, and food.",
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
              "valueString" : "MR022S Shuttle Environmental Microbiology"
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
          "text" : "Flight Duration & Schedule",
          "type" : "string",
          "readOnly" : true,
          "initial" : [
            {
              "valueString" : "< 30 days (All Shuttle flights); preflight L-15 to L-10 d and postflight (no crew time required)"
            }
          ]
        }
      ]
    },
    {
      "linkId" : "orbiter-microbiology",
      "text" : "Orbiter Microbial Sampling Results",
      "type" : "group",
      "item" : [
        {
          "linkId" : "orbiter-microbiology.phase",
          "text" : "Sampling Phase",
          "type" : "choice",
          "required" : true,
          "answerOption" : [
            {
              "valueString" : "Preflight (L-15 to L-10 days)"
            },
            {
              "valueString" : "Postflight"
            }
          ]
        },
        {
          "linkId" : "orbiter-microbiology.air-cfu",
          "text" : "Orbiter Air Viable Microorganisms (CFU/m3)",
          "type" : "decimal"
        },
        {
          "linkId" : "orbiter-microbiology.surface-cfu",
          "text" : "Selected Surfaces Viable Microorganisms (CFU/100cm2)",
          "type" : "decimal"
        },
        {
          "linkId" : "orbiter-microbiology.water-cfu",
          "text" : "Potable Water Viable Microorganisms (CFU/mL)",
          "type" : "decimal"
        },
        {
          "linkId" : "orbiter-microbiology.within-limits",
          "text" : "Microbial Levels Within Shuttle MORD Limits",
          "type" : "boolean",
          "required" : true
        }
      ]
    }
  ]
}

```
