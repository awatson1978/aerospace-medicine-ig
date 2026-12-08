# MR032L ISS Private Family Conferences (PFCs) - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MR032L ISS Private Family Conferences (PFCs)**

## Questionnaire: MR032L ISS Private Family Conferences (PFCs) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr032l-private-family-conferences | *Version*:0.8.2 |
| Active as of 2018-06-25 | *Computable Name*:MR032LPrivateFamilyConferences |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for ISS Private Family Conferences (JSC 28913). Tracks weekly (>= 15 min) private, unmonitored two-way voice and video conferences between crewmembers and families, friends, or colleagues. 

 
Provide weekly (>= 15 min) private, unmonitored two-way voice and video conferences between ISS crewmembers and their families, friends, and colleagues, including holidays and special events. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MR032LPrivateFamilyConferenceQuestionnaire",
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
        "code" : "behavioral"
      }
    },
    {
      "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-document-number",
      "valueString" : "MR032L"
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
          "valueString" : "The ISS crewmember participating in the Private Family Conference"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr032l-private-family-conferences",
  "version" : "0.8.2",
  "name" : "MR032LPrivateFamilyConferences",
  "title" : "MR032L ISS Private Family Conferences (PFCs)",
  "status" : "active",
  "date" : "2018-06-25",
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
  "description" : "NASA Medical Requirements Integration Document for ISS Private Family Conferences (JSC 28913). Tracks weekly (>= 15 min) private, unmonitored two-way voice and video conferences between crewmembers and families, friends, or colleagues.",
  "purpose" : "Provide weekly (>= 15 min) private, unmonitored two-way voice and video conferences between ISS crewmembers and their families, friends, and colleagues, including holidays and special events.",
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
              "valueString" : "MR032L ISS Private Family Conferences (PFCs)"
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
        }
      ]
    },
    {
      "linkId" : "pfc-session",
      "text" : "Private Family Conference Verification",
      "type" : "group",
      "item" : [
        {
          "linkId" : "pfc-session.date",
          "text" : "Conference Date",
          "type" : "date",
          "required" : true
        },
        {
          "linkId" : "pfc-session.duration-min",
          "text" : "Scheduled Duration (minutes, minimum 15)",
          "type" : "integer",
          "required" : true
        },
        {
          "linkId" : "pfc-session.two-way-av",
          "text" : "Two-Way Voice and Two-Way Video Link Established",
          "type" : "boolean",
          "required" : true
        },
        {
          "linkId" : "pfc-session.privacy-verified",
          "text" : "Communication Loops Unmonitored / Privacy Confirmed",
          "type" : "boolean",
          "required" : true
        }
      ]
    }
  ]
}

```
