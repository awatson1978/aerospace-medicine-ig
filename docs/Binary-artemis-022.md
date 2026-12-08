# Tropical fruit salad - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Tropical fruit salad**

## Example Binary: Tropical fruit salad

This content is an example of the [Nutrition Product (logical model)](StructureDefinition-NutritionProduct.md) Logical Model and is not a FHIR Resource

```

{
  "resourceType": "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct",
  "id": "artemis-022",
  "meta": {
    "source": "https://awatson1978.github.io/aerospace-medicine-ig/provenance/synthetic",
    "tag": [
      {
        "code": "HTEST",
        "system": "http://terminology.hl7.org/CodeSystem/v3-ActReason",
        "display": "test health data"
      }
    ]
  },
  "status": "active",
  "code": {
    "text": "Tropical fruit salad"
  },
  "category": [
    {
      "text": "fruit"
    }
  ],
  "instance": [
    {
      "name": "Tropical fruit salad"
    }
  ],
  "note": [
    {
      "text": "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
    }
  ],
  "nutrient": [
    {
      "item": {
        "concept": {
          "coding": [
            {
              "code": "226887002",
              "system": "http://snomed.info/sct",
              "display": "Energy (observable entity)"
            }
          ],
          "text": "Energy (calories)"
        }
      },
      "amount": [
        {
          "numerator": {
            "value": 60,
            "unit": "kcal",
            "system": "http://unitsofmeasure.org",
            "code": "kcal"
          },
          "denominator": {
            "value": 1,
            "unit": "serving"
          }
        }
      ]
    },
    {
      "item": {
        "concept": {
          "coding": [
            {
              "code": "88878007",
              "system": "http://snomed.info/sct",
              "display": "Protein (substance)"
            }
          ],
          "text": "Protein"
        }
      },
      "amount": [
        {
          "numerator": {
            "value": 0.5,
            "unit": "g",
            "system": "http://unitsofmeasure.org",
            "code": "g"
          },
          "denominator": {
            "value": 1,
            "unit": "serving"
          }
        }
      ]
    },
    {
      "item": {
        "concept": {
          "coding": [
            {
              "code": "2331003",
              "system": "http://snomed.info/sct",
              "display": "Carbohydrate (substance)"
            }
          ],
          "text": "Total Carbohydrate"
        }
      },
      "amount": [
        {
          "numerator": {
            "value": 15,
            "unit": "g",
            "system": "http://unitsofmeasure.org",
            "code": "g"
          },
          "denominator": {
            "value": 1,
            "unit": "serving"
          }
        }
      ]
    },
    {
      "item": {
        "concept": {
          "coding": [
            {
              "code": "256674009",
              "system": "http://snomed.info/sct",
              "display": "Fat (substance)"
            }
          ],
          "text": "Total Fat"
        }
      },
      "amount": [
        {
          "numerator": {
            "value": 0,
            "unit": "g",
            "system": "http://unitsofmeasure.org",
            "code": "g"
          },
          "denominator": {
            "value": 1,
            "unit": "serving"
          }
        }
      ]
    },
    {
      "item": {
        "concept": {
          "coding": [
            {
              "code": "116272000",
              "system": "http://snomed.info/sct",
              "display": "Dietary fiber (substance)"
            }
          ],
          "text": "Dietary Fiber"
        }
      },
      "amount": [
        {
          "numerator": {
            "value": 1.5,
            "unit": "g",
            "system": "http://unitsofmeasure.org",
            "code": "g"
          },
          "denominator": {
            "value": 1,
            "unit": "serving"
          }
        }
      ]
    },
    {
      "item": {
        "concept": {
          "coding": [
            {
              "code": "39972003",
              "system": "http://snomed.info/sct",
              "display": "Sodium (substance)"
            }
          ],
          "text": "Sodium"
        }
      },
      "amount": [
        {
          "numerator": {
            "value": 10,
            "unit": "mg",
            "system": "http://unitsofmeasure.org",
            "code": "mg"
          },
          "denominator": {
            "value": 1,
            "unit": "serving"
          }
        }
      ]
    }
  ],
  "characteristic": [
    {
      "type": {
        "text": "Serving Size"
      },
      "valueString": "1 pouch (115 g)"
    },
    {
      "type": {
        "text": "Preparation Method"
      },
      "valueString": "thermostabilized"
    }
  ]
}

```



## Resource Binary Content

application/fhir+json:

```
{snip}
```
