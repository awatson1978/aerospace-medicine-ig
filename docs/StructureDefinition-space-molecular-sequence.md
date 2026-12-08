# Space Molecular Sequence - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Space Molecular Sequence**

## Resource Profile: Space Molecular Sequence 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-molecular-sequence | *Version*:0.8.2 |
| Active as of 2026-12-08 | *Computable Name*:SpaceMolecularSequence |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Molecular sequence data from astronaut genomic, transcriptomic, or proteomic analysis 

**Usages:**

* This Profile is not used by any profiles in this Implementation Guide

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/mitre.fhir.spacehealth|current/StructureDefinition/space-molecular-sequence)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-space-molecular-sequence.csv), [Excel](StructureDefinition-space-molecular-sequence.xlsx), [Schematron](StructureDefinition-space-molecular-sequence.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "space-molecular-sequence",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-molecular-sequence",
  "version" : "0.8.2",
  "name" : "SpaceMolecularSequence",
  "title" : "Space Molecular Sequence",
  "status" : "active",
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
  "description" : "Molecular sequence data from astronaut genomic, transcriptomic, or proteomic analysis",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "fhirVersion" : "4.0.1",
  "mapping" : [
    {
      "identity" : "w5",
      "uri" : "http://hl7.org/fhir/fivews",
      "name" : "FiveWs Pattern Mapping"
    },
    {
      "identity" : "rim",
      "uri" : "http://hl7.org/v3",
      "name" : "RIM Mapping"
    }
  ],
  "kind" : "resource",
  "abstract" : false,
  "type" : "MolecularSequence",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/MolecularSequence",
  "derivation" : "constraint",
  "differential" : {
    "element" : [
      {
        "id" : "MolecularSequence",
        "path" : "MolecularSequence"
      },
      {
        "id" : "MolecularSequence.type",
        "path" : "MolecularSequence.type",
        "short" : "Sequence type (dna, rna, aa)",
        "mustSupport" : true
      },
      {
        "id" : "MolecularSequence.patient",
        "path" : "MolecularSequence.patient",
        "type" : [
          {
            "code" : "Reference",
            "targetProfile" : [
              "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/astronaut"
            ]
          }
        ],
        "mustSupport" : true
      },
      {
        "id" : "MolecularSequence.referenceSeq",
        "path" : "MolecularSequence.referenceSeq",
        "short" : "Reference sequence for alignment",
        "mustSupport" : true
      }
    ]
  }
}

```
