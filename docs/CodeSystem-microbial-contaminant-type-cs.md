# Microbial Contaminant Type Code System - Aerospace Medicine Implementation Guide v0.7.8

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Microbial Contaminant Type Code System**

## CodeSystem: Microbial Contaminant Type Code System (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/microbial-contaminant-type-cs | *Version*:0.7.8 |
| Active as of 2026-12-07 | *Computable Name*:MicrobialContaminantTypeCS |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Types of microbial contamination relevant to planetary protection 

 This Code system is referenced in the content logical definition of the following value sets: 

* [MicrobialContaminantTypeVS](ValueSet-microbial-contaminant-type-vs.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "microbial-contaminant-type-cs",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/microbial-contaminant-type-cs",
  "version" : "0.7.8",
  "name" : "MicrobialContaminantTypeCS",
  "title" : "Microbial Contaminant Type Code System",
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
  "description" : "Types of microbial contamination relevant to planetary protection",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 5,
  "concept" : [
    {
      "code" : "bacterial-spore",
      "display" : "Bacterial Spore",
      "definition" : "Heat-resistant bacterial endospore"
    },
    {
      "code" : "fungal-spore",
      "display" : "Fungal Spore",
      "definition" : "Fungal spore capable of surviving environmental extremes"
    },
    {
      "code" : "vegetative-bacteria",
      "display" : "Vegetative Bacteria",
      "definition" : "Actively growing bacterial cell"
    },
    {
      "code" : "biofilm",
      "display" : "Biofilm",
      "definition" : "Microbial community embedded in extracellular polymer matrix"
    },
    {
      "code" : "viable-microbe",
      "display" : "Viable Microbe",
      "definition" : "Any culturable or metabolically active microorganism"
    }
  ]
}

```
