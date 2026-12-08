# NASA Medical Hardware - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NASA Medical Hardware**

## CodeSystem: NASA Medical Hardware (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs | *Version*:0.8.2 |
| Active as of 2026-12-08 | *Computable Name*:NASAMedicalHardwareCS |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Medical equipment and hardware used in NASA medical requirements. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [NASACardiovascularEquipmentVS](ValueSet-nasa-cardiovascular-equipment-vs.md)
* [NASAExerciseEquipmentVS](ValueSet-nasa-exercise-equipment-vs.md)
* [NASAMedicalHardwareVS](ValueSet-nasa-medical-hardware-vs.md)
* [NASARadiationEquipmentVS](ValueSet-nasa-radiation-equipment-vs.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "nasa-medical-hardware-cs",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs",
  "version" : "0.8.2",
  "name" : "NASAMedicalHardwareCS",
  "title" : "NASA Medical Hardware",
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
  "description" : "Medical equipment and hardware used in NASA medical requirements.",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 31,
  "concept" : [
    {
      "code" : "cpd",
      "display" : "Crew Passive Dosimeter",
      "definition" : "Personal radiation dosimeter worn continuously by crewmembers."
    },
    {
      "code" : "tepc",
      "display" : "Tissue Equivalent Proportional Counter",
      "definition" : "Active radiation detector measuring dose equivalent rates."
    },
    {
      "code" : "evcpds",
      "display" : "EVA Crew Personal Dosimeter System",
      "definition" : "Dosimeter system worn during extravehicular activities."
    },
    {
      "code" : "iv-tepc",
      "display" : "Intravehicular TEPC",
      "definition" : "TEPC for monitoring radiation inside the vehicle."
    },
    {
      "code" : "ram",
      "display" : "Radiation Area Monitor",
      "definition" : "Fixed location radiation monitoring device."
    },
    {
      "code" : "12-lead-ecg",
      "display" : "12-Lead ECG Machine",
      "definition" : "Electrocardiograph for recording 12-lead cardiac electrical activity."
    },
    {
      "code" : "marquette-case",
      "display" : "Marquette CASE 15",
      "definition" : "ECG system used for exercise stress testing."
    },
    {
      "code" : "blood-pressure-monitor",
      "display" : "Blood Pressure Monitor",
      "definition" : "Device for measuring systolic and diastolic blood pressure."
    },
    {
      "code" : "t2-treadmill",
      "display" : "T2 Treadmill",
      "definition" : "ISS T2 treadmill for aerobic exercise countermeasures."
    },
    {
      "code" : "ared",
      "display" : "Advanced Resistive Exercise Device",
      "definition" : "ISS resistive exercise device for strength training."
    },
    {
      "code" : "cevis",
      "display" : "Cycle Ergometer with Vibration Isolation",
      "definition" : "ISS cycle ergometer for cardiovascular exercise."
    },
    {
      "code" : "quinton-treadmill",
      "display" : "Quinton 1860 Treadmill",
      "definition" : "Treadmill used for exercise stress testing on ground."
    },
    {
      "code" : "cybex-leg-press",
      "display" : "Cybex Leg Press",
      "definition" : "Leg press machine for lower body strength assessment."
    },
    {
      "code" : "hand-grip-dynamometer",
      "display" : "Hand Grip Dynamometer",
      "definition" : "Device for measuring hand grip strength."
    },
    {
      "code" : "sit-reach-bench",
      "display" : "Sit and Reach Bench",
      "definition" : "Equipment for flexibility assessment."
    },
    {
      "code" : "smith-bench",
      "display" : "Smith Bench",
      "definition" : "Bench press with guided barbell for strength testing."
    },
    {
      "code" : "mmd",
      "display" : "Mass Measurement Device",
      "definition" : "Russian device for measuring body mass in microgravity."
    },
    {
      "code" : "dexa",
      "display" : "DEXA Scanner",
      "definition" : "Dual-energy X-ray absorptiometry for bone density measurement."
    },
    {
      "code" : "audiometer",
      "display" : "Audiometer",
      "definition" : "Device for measuring hearing thresholds."
    },
    {
      "code" : "tympanometer",
      "display" : "Tympanometer",
      "definition" : "Device for assessing middle ear function."
    },
    {
      "code" : "ooha-headset",
      "display" : "OOHA Headset",
      "definition" : "On-Orbit Hearing Assessment headset."
    },
    {
      "code" : "kuduwave",
      "display" : "KUDUwave Software",
      "definition" : "Software for on-orbit audiometric testing."
    },
    {
      "code" : "microbial-air-sampler",
      "display" : "Microbial Air Sampler III",
      "definition" : "Device for collecting airborne microbial samples."
    },
    {
      "code" : "water-sample-kit",
      "display" : "Water Sample Collection Kit",
      "definition" : "Kit for collecting potable water samples."
    },
    {
      "code" : "surface-swab-kit",
      "display" : "Surface Swab Collection Kit",
      "definition" : "Kit for collecting surface microbial samples."
    },
    {
      "code" : "csa-cp",
      "display" : "Compound Specific Analyzer - Combustion Products",
      "definition" : "Portable analyzer measuring CO, HCl, and HCN combustion products aboard ISS (MR008L)."
    },
    {
      "code" : "gsc",
      "display" : "Grab Sample Container",
      "definition" : "Evacuated canister for archiving ISS cabin air volatile organic compound samples (MR036L)."
    },
    {
      "code" : "rad-detector",
      "display" : "Radiation Assessment Detector (Rad Detector)",
      "definition" : "Active charged-particle and neutron detector for ISS internal radiation monitoring (MR092L)."
    },
    {
      "code" : "isokinetic-dynamometer",
      "display" : "Isokinetic Dynamometer",
      "definition" : "Clinical dynamometer for pre- and postflight concentric/eccentric torque and endurance testing (MEDB 5.3)."
    },
    {
      "code" : "winscat",
      "display" : "WinSCAT Cognitive Assessment Software",
      "definition" : "Windows Spaceflight Cognitive Assessment Tool running on Station Support Computer (MEDB 7.4)."
    },
    {
      "code" : "ehs-water-kit",
      "display" : "EHS Water Kit",
      "definition" : "Environmental Health System kit for ISS potable water microbial and chemical analysis (MR051L/MR054L)."
    }
  ]
}

```
