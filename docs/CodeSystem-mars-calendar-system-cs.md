# Mars Calendar System Code System - Aerospace Medicine Implementation Guide v0.8.1

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Mars Calendar System Code System**

## CodeSystem: Mars Calendar System Code System (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/mars-calendar-system-cs | *Version*:0.8.1 |
| Active as of 2026-12-07 | *Computable Name*:MarsCalendarSystemCS |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Civil calendar systems proposed for Mars. No Mars calendar is official; this code system names the ones this guide can carry so that others can be added without changing clinical resources. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [MarsCalendarSystemVS](ValueSet-mars-calendar-system-vs.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "mars-calendar-system-cs",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/mars-calendar-system-cs",
  "version" : "0.8.1",
  "name" : "MarsCalendarSystemCS",
  "title" : "Mars Calendar System Code System",
  "status" : "active",
  "experimental" : true,
  "date" : "2026-12-07T22:15:53-07:00",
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
  "description" : "Civil calendar systems proposed for Mars. No Mars calendar is official; this code system names the ones this guide can carry so that others can be added without changing clinical resources.",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 1,
  "concept" : [
    {
      "code" : "mce",
      "display" : "Martian Common Era",
      "definition" : "The Martian Common Era calendar (Fulton, 2008; marscalendar.org): 24 months, 668 or 669 sols per year, year 1 beginning at the northern vernal equinox nearest the start of the terrestrial Common Era. Unofficial and recognised by no space agency or government."
    }
  ]
}

```
