# Space Exercise Modality Code System - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Space Exercise Modality Code System**

## CodeSystem: Space Exercise Modality Code System (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/space-exercise-modality-cs | *Version*:0.8.2 |
| Active as of 2026-12-08 | *Computable Name*:SpaceExerciseModalityCS |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Spaceflight-specific exercise modalities used in microgravity and partial gravity environments (e.g., ISS treadmill, ARED resistive training, artificial gravity). 

 This Code system is referenced in the content logical definition of the following value sets: 

* [SpaceExerciseModalityVS](ValueSet-space-exercise-modality-vs.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "space-exercise-modality-cs",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/space-exercise-modality-cs",
  "version" : "0.8.2",
  "name" : "SpaceExerciseModalityCS",
  "title" : "Space Exercise Modality Code System",
  "status" : "active",
  "experimental" : true,
  "date" : "2026-12-08T08:07:57-07:00",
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
  "description" : "Spaceflight-specific exercise modalities used in microgravity and partial gravity environments (e.g., ISS treadmill, ARED resistive training, artificial gravity).",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 9,
  "concept" : [
    {
      "code" : "treadmill",
      "display" : "Treadmill running in microgravity",
      "definition" : "Running or walking on a vibration-isolated treadmill with harness-based body-weight simulation."
    },
    {
      "code" : "cycle-ergometer",
      "display" : "Cycle ergometer (CEVIS or equivalent)",
      "definition" : "Seated or supine cycling on a vibration-isolated ergometer with adjustable resistance."
    },
    {
      "code" : "ared-resistive",
      "display" : "ARED resistive exercise",
      "definition" : "Heavy-load resistive exercise using a flywheel or vacuum-based Advanced Resistive Exercise Device."
    },
    {
      "code" : "resistive-squat",
      "display" : "Resistive squats",
      "definition" : "Squat movements using ARED or equivalent resistive hardware."
    },
    {
      "code" : "resistive-deadlift",
      "display" : "Resistive deadlifts",
      "definition" : "Deadlift movements using ARED or equivalent resistive hardware."
    },
    {
      "code" : "resistive-calfraise",
      "display" : "Resistive calf raises",
      "definition" : "Calf-raise movements using ARED or equivalent resistive hardware."
    },
    {
      "code" : "ag-centrifuge",
      "display" : "Artificial gravity centrifuge exercise",
      "definition" : "Exercise performed in a short-radius or long-radius centrifuge providing partial or full gravity."
    },
    {
      "code" : "elastic-band",
      "display" : "Elastic band exercise",
      "definition" : "Portable elastic-band or bungee-based resistive training."
    },
    {
      "code" : "body-weight-sim",
      "display" : "Body-weight simulation harness",
      "definition" : "Exercise performed with harness-based body-weight simulation, typically on a treadmill."
    }
  ]
}

```
