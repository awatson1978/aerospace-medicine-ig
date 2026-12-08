# MEDB 5.3 Isokinetic Testing - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MEDB 5.3 Isokinetic Testing**

## Questionnaire: MEDB 5.3 Isokinetic Testing 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-5-3-isokinetic-testing | *Version*:0.8.2 |
| Active as of 2014-06-13 | *Computable Name*:MEDB53IsokineticTesting |
| **Copyright/Legal**: NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913 | |

 
NASA Medical Requirements Integration Document for pre- and postflight Isokinetic Testing (JSC 28913 / MR079L). Measures concentric and eccentric peak torque (strength) and total work (endurance) of knee, ankle, and trunk muscle groups. 

 
Provide objective pre- and postflight isokinetic peak torque and total work measures for knee, ankle, and trunk muscle groups to evaluate in-flight countermeasures and postflight rehabilitation. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "MEDB53IsokineticTestingQuestionnaire",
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
        "code" : "bone-muscle-exercise"
      }
    },
    {
      "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-document-number",
      "valueString" : "MEDB 5.3"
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
          "valueString" : "The astronaut/crewmember undergoing isokinetic dynamometry"
        }
      ],
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
    }
  ],
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-5-3-isokinetic-testing",
  "version" : "0.8.2",
  "name" : "MEDB53IsokineticTesting",
  "title" : "MEDB 5.3 Isokinetic Testing",
  "status" : "active",
  "date" : "2014-06-13",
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
  "description" : "NASA Medical Requirements Integration Document for pre- and postflight Isokinetic Testing (JSC 28913 / MR079L). Measures concentric and eccentric peak torque (strength) and total work (endurance) of knee, ankle, and trunk muscle groups.",
  "purpose" : "Provide objective pre- and postflight isokinetic peak torque and total work measures for knee, ankle, and trunk muscle groups to evaluate in-flight countermeasures and postflight rehabilitation.",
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
              "valueString" : "MEDB 5.3 Isokinetic Testing"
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
                "code" : "bone-muscle-exercise",
                "display" : "Bone, Muscle & Exercise"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs",
                "code" : "bone-muscle-exercise",
                "display" : "Bone, Muscle & Exercise"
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
              "valueString" : ">= 30 days; L-9/6 m familiarization (75 min), L-90/30 d MAT (60 min), postflight R+5/7 & R+30"
            }
          ]
        }
      ]
    },
    {
      "linkId" : "test-setup",
      "text" : "Isokinetic Test Setup",
      "type" : "group",
      "item" : [
        {
          "linkId" : "test-setup.hardware",
          "text" : "Testing Hardware",
          "type" : "choice",
          "answerOption" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "isokinetic-dynamometer",
                "display" : "Isokinetic Dynamometer"
              }
            }
          ],
          "initial" : [
            {
              "valueCoding" : {
                "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
                "code" : "isokinetic-dynamometer",
                "display" : "Isokinetic Dynamometer"
              }
            }
          ]
        },
        {
          "linkId" : "test-setup.tested-limb",
          "text" : "Tested Limb (default right unless prior injury)",
          "type" : "choice",
          "required" : true,
          "answerOption" : [
            {
              "valueString" : "Right"
            },
            {
              "valueString" : "Left"
            }
          ]
        }
      ]
    },
    {
      "linkId" : "isokinetic-results",
      "text" : "Isokinetic Peak Torque & Endurance Results",
      "type" : "group",
      "item" : [
        {
          "linkId" : "isokinetic-results.knee-ext-60-torque",
          "text" : "Concentric Knee Extension 60 deg/s (5 reps) Peak Torque (N*m)",
          "type" : "decimal"
        },
        {
          "linkId" : "isokinetic-results.knee-flex-60-torque",
          "text" : "Concentric Knee Flexion 60 deg/s (5 reps) Peak Torque (N*m)",
          "type" : "decimal"
        },
        {
          "linkId" : "isokinetic-results.knee-180-work",
          "text" : "Concentric Knee Extension/Flexion 180 deg/s (21 reps) Total Work (J)",
          "type" : "decimal"
        },
        {
          "linkId" : "isokinetic-results.ankle-conc-30-torque",
          "text" : "Concentric Ankle Plantarflexion/Dorsiflexion 30 deg/s (5 reps) Peak Torque (N*m)",
          "type" : "decimal"
        },
        {
          "linkId" : "isokinetic-results.ankle-ecc-30-torque",
          "text" : "Eccentric Ankle Plantarflexion/Dorsiflexion 30 deg/s (5 reps) Peak Torque (N*m)",
          "type" : "decimal"
        },
        {
          "linkId" : "isokinetic-results.trunk-conc-60-torque",
          "text" : "Concentric Trunk Extension/Flexion 60 deg/s (5 reps) Peak Torque (N*m)",
          "type" : "decimal"
        }
      ]
    }
  ]
}

```
