# Biomanufacturing Metric Code System - Aerospace Medicine Implementation Guide v0.7.8

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Biomanufacturing Metric Code System**

## CodeSystem: Biomanufacturing Metric Code System (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/biomanufacturing-metric-cs | *Version*:0.7.8 |
| Active as of 2026-12-07 | *Computable Name*:BiomanufacturingMetricCS |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Component codes for biomanufacturing output observations 

 This Code system is referenced in the content logical definition of the following value sets: 

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "biomanufacturing-metric-cs",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/biomanufacturing-metric-cs",
  "version" : "0.7.8",
  "name" : "BiomanufacturingMetricCS",
  "title" : "Biomanufacturing Metric Code System",
  "status" : "active",
  "experimental" : true,
  "date" : "2026-12-07T19:11:03-07:00",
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
  "description" : "Component codes for biomanufacturing output observations",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 3,
  "concept" : [
    {
      "code" : "output-quantity",
      "display" : "Output Quantity",
      "definition" : "Total output quantity (kg, L, mol)"
    },
    {
      "code" : "output-rate",
      "display" : "Output Rate",
      "definition" : "Production rate per day or per cycle"
    },
    {
      "code" : "energy-input",
      "display" : "Energy Input",
      "definition" : "Energy consumed by the process"
    }
  ]
}

```
