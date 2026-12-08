# MEDB 1.13 Body Mass Measurement - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MEDB 1.13 Body Mass Measurement**

## Questionnaire: MEDB 1.13 Body Mass Measurement 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-1-13-body-mass | *Version*:0.8.2 |
| Active as of 2012-11-08 | *Computable Name*:MEDB113BodyMass |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for body mass measurement tracking. 

 
To track body mass changes during spaceflight as an indicator of nutritional status. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MEDB113BodyMassQuestionnaire",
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
        "code" : "physical-examination"
      }
    },
    {
      "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-document-number",
      "valueString" : "MEDB 1.13"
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
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-1-13-body-mass",
  "version" : "0.8.2",
  "name" : "MEDB113BodyMass",
  "title" : "MEDB 1.13 Body Mass Measurement",
  "status" : "active",
  "date" : "2012-11-08",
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
  "description" : "NASA Medical Requirements Integration Document for body mass measurement tracking.",
  "purpose" : "To track body mass changes during spaceflight as an indicator of nutritional status.",
  "copyright" : "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913",
  "item" : [
    {
      "linkId" : "overview",
      "text" : "Medical Requirements Overview",
      "type" : "group",
      "item" : [
        {
          "linkId" : "overview.mrid-number",
          "text" : "MRID Number",
          "type" : "string",
          "readOnly" : true,
          "initial" : [
            {
              "valueString" : "MEDB 1.13 Body Mass Measurement"
            }
          ]
        }
      ]
    },
    {
      "linkId" : "preflight-measurements",
      "text" : "Preflight Measurements",
      "type" : "group",
      "item" : [
        {
          "linkId" : "preflight-measurements.date",
          "text" : "Measurement Date",
          "type" : "date"
        },
        {
          "linkId" : "preflight-measurements.body-mass",
          "code" : [
            {
              "system" : "http://loinc.org",
              "code" : "29463-7",
              "display" : "Body weight"
            }
          ],
          "text" : "Body Mass (kg)",
          "type" : "decimal"
        },
        {
          "linkId" : "preflight-measurements.height",
          "code" : [
            {
              "system" : "http://loinc.org",
              "code" : "8302-2",
              "display" : "Body height"
            }
          ],
          "text" : "Height (cm)",
          "type" : "decimal"
        },
        {
          "linkId" : "preflight-measurements.bmi",
          "code" : [
            {
              "system" : "http://loinc.org",
              "code" : "39156-5",
              "display" : "Body mass index (BMI) [Ratio]"
            }
          ],
          "text" : "BMI (kg/m²)",
          "type" : "decimal"
        }
      ]
    },
    {
      "linkId" : "inflight-measurements",
      "text" : "In-Flight Measurements",
      "type" : "group",
      "item" : [
        {
          "linkId" : "inflight-measurements.schedule",
          "text" : "Measurement Schedule",
          "type" : "string",
          "initial" : [
            {
              "valueString" : "Weekly"
            }
          ]
        },
        {
          "linkId" : "inflight-measurements.flight-day",
          "text" : "Flight Day",
          "type" : "integer"
        },
        {
          "linkId" : "inflight-measurements.body-mass",
          "text" : "Body Mass (kg)",
          "type" : "decimal"
        },
        {
          "linkId" : "inflight-measurements.change-from-preflight",
          "text" : "Change from Preflight (%)",
          "type" : "decimal"
        },
        {
          "linkId" : "inflight-measurements.mass-loss-alert",
          "text" : "Mass Loss Alert (>5%)",
          "type" : "boolean"
        }
      ]
    },
    {
      "linkId" : "postflight-measurements",
      "text" : "Postflight Measurements",
      "type" : "group",
      "item" : [
        {
          "linkId" : "postflight-measurements.body-mass",
          "text" : "Body Mass (kg)",
          "type" : "decimal"
        },
        {
          "linkId" : "postflight-measurements.total-change",
          "text" : "Total Mass Change (%)",
          "type" : "decimal"
        }
      ]
    },
    {
      "linkId" : "data-delivery",
      "text" : "Data Delivery",
      "type" : "group",
      "item" : [
        {
          "linkId" : "data-delivery.archive",
          "text" : "Data Archive",
          "type" : "choice",
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-data-archive-cs",
                "code" : "mmis",
                "display" : "Medical Mission Information System"
              }
            }
          ]
        }
      ]
    }
  ]
}

```
