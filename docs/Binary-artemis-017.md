# Granola with blueberries - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Granola with blueberries**

## Example Binary: Granola with blueberries

This content is an example of the [Nutrition Product (logical model)](StructureDefinition-NutritionProduct.md) Logical Model and is not a FHIR Resource

```

{
  "resourceType": "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/NutritionProduct",
  "id": "artemis-017",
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
    "text": "Granola with blueberries"
  },
  "category": [
    {
      "text": "breakfast"
    }
  ],
  "instance": [
    {
      "name": "Granola with blueberries"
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
            "value": 270,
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
            "value": 6.5,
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
            "value": 43,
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
            "value": 8,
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
            "value": 4.5,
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
            "value": 110,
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
      "valueString": "1 pouch (65 g)"
    },
    {
      "type": {
        "text": "Preparation Method"
      },
      "valueString": "rehydratable"
    }
  ]
}

```



## Resource Binary Content

application/fhir+json:

```
{snip}
```
