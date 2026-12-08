# MCE Weekday Code System - Aerospace Medicine Implementation Guide v0.8.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MCE Weekday Code System**

## CodeSystem: MCE Weekday Code System (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/mce-weekday-cs | *Version*:0.8.0 |
| Active as of 2026-12-07 | *Computable Name*:MCEWeekdayCS |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Days of the continuous seven-sol week of the Martian Common Era calendar. The cycle is not reset at year boundaries; 1/1/1 MCE is a Sunday. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [MCEWeekdayVS](ValueSet-mce-weekday-vs.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "mce-weekday-cs",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/mce-weekday-cs",
  "version" : "0.8.0",
  "name" : "MCEWeekdayCS",
  "title" : "MCE Weekday Code System",
  "status" : "active",
  "experimental" : true,
  "date" : "2026-12-07T21:40:38-07:00",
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
  "description" : "Days of the continuous seven-sol week of the Martian Common Era calendar. The cycle is not reset at year boundaries; 1/1/1 MCE is a Sunday.",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 7,
  "concept" : [
    {
      "code" : "sun",
      "display" : "Sunday"
    },
    {
      "code" : "mon",
      "display" : "Monday"
    },
    {
      "code" : "tue",
      "display" : "Tuesday"
    },
    {
      "code" : "wed",
      "display" : "Wednesday"
    },
    {
      "code" : "thu",
      "display" : "Thursday"
    },
    {
      "code" : "fri",
      "display" : "Friday"
    },
    {
      "code" : "sat",
      "display" : "Saturday"
    }
  ]
}

```
