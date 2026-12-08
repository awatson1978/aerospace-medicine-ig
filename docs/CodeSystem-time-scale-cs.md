# Time Scale Code System - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Time Scale Code System**

## CodeSystem: Time Scale Code System (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/time-scale-cs | *Version*:0.8.2 |
| Active as of 2026-12-08 | *Computable Name*:TimeScaleCS |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Time scales and clock readouts used in space operations. Shared across planetary bodies: the Mars scales are defined now, and lunar and further atomic scales are added as new codes. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [MarsTimeScaleVS](ValueSet-mars-time-scale-vs.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "time-scale-cs",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/time-scale-cs",
  "version" : "0.8.2",
  "name" : "TimeScaleCS",
  "title" : "Time Scale Code System",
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
  "description" : "Time scales and clock readouts used in space operations. Shared across planetary bodies: the Mars scales are defined now, and lunar and further atomic scales are added as new codes.",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 7,
  "concept" : [
    {
      "code" : "UTC",
      "display" : "Coordinated Universal Time",
      "definition" : "The terrestrial civil time scale, kept within 0.9 s of UT1 by leap seconds. The time scale of FHIR instant and dateTime values that carry a Z or numeric offset."
    },
    {
      "code" : "TAI",
      "display" : "International Atomic Time",
      "definition" : "Continuous atomic time scale with no leap seconds. TAI - UTC has been 37 s since 2017-01-01."
    },
    {
      "code" : "TT",
      "display" : "Terrestrial Time",
      "definition" : "Uniform time scale used for ephemerides. TT = TAI + 32.184 s. The input time scale of the Mars24 algorithm."
    },
    {
      "code" : "MTC",
      "display" : "Coordinated Mars Time",
      "definition" : "Mean solar time at the Mars prime meridian (Airy-0), shown as 24 stretched hours per sol. NASA's Mars24 calls the same quantity Mean Solar Time (MST) or Airy Mean Time. MTC is a convention, not a standard ratified by the IAU or ISO."
    },
    {
      "code" : "MXT",
      "display" : "Mars Extended Time",
      "definition" : "The same elapsed fraction of a sol as MTC, shown in SI hours, minutes and seconds counted from Airy-0 mean midnight, so the readout runs to about 24:39:35. A MarsDate convention."
    },
    {
      "code" : "LMST",
      "display" : "Local Mean Solar Time",
      "definition" : "Mean solar time at a stated Mars longitude: MTC plus the east-positive longitude divided by 15 degrees per hour. Requires a location."
    },
    {
      "code" : "LTST",
      "display" : "Local True Solar Time",
      "definition" : "Apparent solar time at a stated Mars longitude: LMST plus the Mars equation of time. Follows the actual Sun and can differ from LMST by about 50 minutes. Requires a location."
    }
  ]
}

```
