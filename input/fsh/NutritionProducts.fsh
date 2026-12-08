// Logical model of the FHIR R5 NutritionProduct resource, for use in this R4 guide.
// NutritionProduct does not exist in R4, so it is carried as a logical model whose
// instances (the Artemis II crew menu) are validated as logical-model examples. The
// logical-target extension lets SUSHI and the IG Publisher accept instances of it.
Logical: NutritionProduct
Parent: Base
Id: NutritionProduct
Title: "Nutrition Product (logical model)"
Description: "A product used for nutritional purposes. Logical model mirroring the FHIR R5 NutritionProduct resource so that R4 implementations can exchange space food-item catalogues with nutrition facts; instances carry resourceType NutritionProduct."
* ^status = #active
* ^extension[http://hl7.org/fhir/tools/StructureDefinition/logical-target].valueBoolean = true
* id 0..1 id "Logical id of this product record"
* meta 0..1 Meta "Metadata about the record, including provenance (meta.source) and the HTEST tag"
* status 1..1 code "active | inactive | entered-in-error"
* code 0..1 CodeableConcept "A code that identifies the product"
* category 0..* CodeableConcept "Broad product groups or categories"
* note 0..* Annotation "Comments made about the product"
* instance 0..* BackboneElement "One or more physical instances or occurrences of the nutrition product"
* instance.name 0..1 string "The name for the specific product"
* nutrient 0..* BackboneElement "The product's nutritional information expressed by the nutrients"
* nutrient.item 0..1 BackboneElement "The (relevant) nutrients in the product (R5 CodeableReference shape)"
* nutrient.item.concept 0..1 CodeableConcept "Coded SNOMED CT substance/nutrient concept identifying the nutrient"
* nutrient.amount 0..* Ratio "The amount of nutrient expressed per serving (numerator = Quantity, denominator = 1 serving)"
* characteristic 0..* BackboneElement "Specifies descriptive properties of the nutrition product (serving size, preparation method)"
* characteristic.type 1..1 CodeableConcept "Code specifying the type of characteristic"
* characteristic.valueString 0..1 string "The value of the characteristic"

Instance: artemis-001
InstanceOf: NutritionProduct
Title: "Coffee"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Coffee"
* category[0].text = "beverage"
* instance[0].name = "Coffee"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 4
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 0.3
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 0.5
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 5
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 beverage pouch (240 mL)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-002
InstanceOf: NutritionProduct
Title: "Green tea"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Green tea"
* category[0].text = "beverage"
* instance[0].name = "Green tea"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 2
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 0.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 0.5
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 2
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 beverage pouch (240 mL)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-003
InstanceOf: NutritionProduct
Title: "Mango-peach smoothie"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Mango-peach smoothie"
* category[0].text = "beverage"
* instance[0].name = "Mango-peach smoothie"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 120
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 1.5
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 28.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 2.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 15
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 beverage pouch (240 mL)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-004
InstanceOf: NutritionProduct
Title: "Chocolate breakfast drink"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Chocolate breakfast drink"
* category[0].text = "beverage"
* instance[0].name = "Chocolate breakfast drink"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 130
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 5.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 22.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 2.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 1.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 160
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 beverage pouch (240 mL)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-005
InstanceOf: NutritionProduct
Title: "Vanilla breakfast drink"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Vanilla breakfast drink"
* category[0].text = "beverage"
* instance[0].name = "Vanilla breakfast drink"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 130
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 5.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 22.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 2.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 1.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 150
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 beverage pouch (240 mL)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-006
InstanceOf: NutritionProduct
Title: "Strawberry breakfast drink"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Strawberry breakfast drink"
* category[0].text = "beverage"
* instance[0].name = "Strawberry breakfast drink"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 130
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 5.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 23.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 2.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 1.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 145
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 beverage pouch (240 mL)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-007
InstanceOf: NutritionProduct
Title: "Lemonade"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Lemonade"
* category[0].text = "beverage"
* instance[0].name = "Lemonade"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 103
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 0.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 26.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 20
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 beverage pouch (240 mL)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-008
InstanceOf: NutritionProduct
Title: "Apple cider"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Apple cider"
* category[0].text = "beverage"
* instance[0].name = "Apple cider"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 90
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 0.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 22.5
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 15
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 beverage pouch (240 mL)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-009
InstanceOf: NutritionProduct
Title: "Pineapple drink"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Pineapple drink"
* category[0].text = "beverage"
* instance[0].name = "Pineapple drink"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 90
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 0.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 22.5
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 10
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 beverage pouch (240 mL)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-010
InstanceOf: NutritionProduct
Title: "Cocoa"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Cocoa"
* category[0].text = "beverage"
* instance[0].name = "Cocoa"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 151
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 3.5
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 27.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 3.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 2.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 170
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 beverage pouch (240 mL)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-011
InstanceOf: NutritionProduct
Title: "Tortillas"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Tortillas"
* category[0].text = "grain"
* instance[0].name = "Tortillas"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 150
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 4.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 26.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 3.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 1.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 320
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 tortilla (49 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-012
InstanceOf: NutritionProduct
Title: "Wheat flat bread"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Wheat flat bread"
* category[0].text = "grain"
* instance[0].name = "Wheat flat bread"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 172
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 6.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 30.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 3.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 3.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 290
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 flatbread (60 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-013
InstanceOf: NutritionProduct
Title: "Vegetable quiche"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Vegetable quiche"
* category[0].text = "entrée"
* instance[0].name = "Vegetable quiche"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 386
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 15.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 26.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 25.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 2.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 580
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (170 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-014
InstanceOf: NutritionProduct
Title: "Breakfast sausage"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Breakfast sausage"
* category[0].text = "protein"
* instance[0].name = "Breakfast sausage"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 198
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 12.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 1.5
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 16.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 460
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (60 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-015
InstanceOf: NutritionProduct
Title: "Couscous with nuts"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Couscous with nuts"
* category[0].text = "entrée"
* instance[0].name = "Couscous with nuts"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 280
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 9.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 40.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 9.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 4.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 310
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (150 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-016
InstanceOf: NutritionProduct
Title: "Mango salad"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Mango salad"
* category[0].text = "fruit"
* instance[0].name = "Mango salad"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 78
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 1.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 19.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 2.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 5
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (115 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "thermostabilized"

Instance: artemis-017
InstanceOf: NutritionProduct
Title: "Granola with blueberries"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Granola with blueberries"
* category[0].text = "breakfast"
* instance[0].name = "Granola with blueberries"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 270
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 6.5
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 43.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 8.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 4.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 110
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (65 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-018
InstanceOf: NutritionProduct
Title: "Barbecued beef brisket"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Barbecued beef brisket"
* category[0].text = "protein"
* instance[0].name = "Barbecued beef brisket"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 500
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 38.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 16.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 31.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 720
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (170 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "irradiated"

Instance: artemis-019
InstanceOf: NutritionProduct
Title: "Broccoli au gratin"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Broccoli au gratin"
* category[0].text = "vegetable"
* instance[0].name = "Broccoli au gratin"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 190
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 9.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 14.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 11.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 3.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 440
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (140 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-020
InstanceOf: NutritionProduct
Title: "Spicy green beans"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Spicy green beans"
* category[0].text = "vegetable"
* instance[0].name = "Spicy green beans"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 75
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 2.5
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 11.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 2.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 3.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 280
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (125 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-021
InstanceOf: NutritionProduct
Title: "Macaroni & cheese"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Macaroni & cheese"
* category[0].text = "entrée"
* instance[0].name = "Macaroni & cheese"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 328
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 13.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 38.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 14.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 2.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 620
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (170 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-022
InstanceOf: NutritionProduct
Title: "Tropical fruit salad"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Tropical fruit salad"
* category[0].text = "fruit"
* instance[0].name = "Tropical fruit salad"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 60
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 0.5
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 15.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 1.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 10
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (115 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "thermostabilized"

Instance: artemis-023
InstanceOf: NutritionProduct
Title: "Butternut squash"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Butternut squash"
* category[0].text = "vegetable"
* instance[0].name = "Butternut squash"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 72
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 1.5
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 16.5
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 3.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 180
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (130 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-024
InstanceOf: NutritionProduct
Title: "Cauliflower au gratin"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Cauliflower au gratin"
* category[0].text = "vegetable"
* instance[0].name = "Cauliflower au gratin"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 165
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 7.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 12.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 10.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 2.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 390
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (135 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "rehydratable"

Instance: artemis-025
InstanceOf: NutritionProduct
Title: "Almonds"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Almonds"
* category[0].text = "snack"
* instance[0].name = "Almonds"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 164
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 6.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 6.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 14.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 3.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 95
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 packet (28 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-026
InstanceOf: NutritionProduct
Title: "Cashews"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Cashews"
* category[0].text = "snack"
* instance[0].name = "Cashews"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 157
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 5.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 9.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 12.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 1.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 90
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 packet (28 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-027
InstanceOf: NutritionProduct
Title: "Maple syrup"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Maple syrup"
* category[0].text = "condiment"
* instance[0].name = "Maple syrup"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 52
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 0.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 13.5
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 2
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 packet (20 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-028
InstanceOf: NutritionProduct
Title: "Chocolate spread"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Chocolate spread"
* category[0].text = "condiment"
* instance[0].name = "Chocolate spread"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 80
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 1.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 9.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 4.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 10
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 packet (15 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-029
InstanceOf: NutritionProduct
Title: "Peanut butter"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Peanut butter"
* category[0].text = "condiment"
* instance[0].name = "Peanut butter"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 88
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 3.5
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 3.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 7.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 1.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 65
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 packet (15 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-030
InstanceOf: NutritionProduct
Title: "Almond butter"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Almond butter"
* category[0].text = "condiment"
* instance[0].name = "Almond butter"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 92
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 3.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 3.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 8.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 1.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 35
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 packet (15 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-031
InstanceOf: NutritionProduct
Title: "Hot sauce"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Hot sauce"
* category[0].text = "condiment"
* instance[0].name = "Hot sauce"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 1
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 0.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 0.2
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 120
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 packet (5 mL)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-032
InstanceOf: NutritionProduct
Title: "Spicy mustard"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Spicy mustard"
* category[0].text = "condiment"
* instance[0].name = "Spicy mustard"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 5
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 0.3
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 0.4
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.3
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.2
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 65
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 packet (5 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-033
InstanceOf: NutritionProduct
Title: "Strawberry jam"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Strawberry jam"
* category[0].text = "condiment"
* instance[0].name = "Strawberry jam"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 37
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 0.1
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 9.5
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.2
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 5
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 packet (14 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-034
InstanceOf: NutritionProduct
Title: "Honey"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Honey"
* category[0].text = "condiment"
* instance[0].name = "Honey"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 43
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 0.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 11.5
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 1
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 packet (14 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-035
InstanceOf: NutritionProduct
Title: "Cinnamon"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Cinnamon"
* category[0].text = "condiment"
* instance[0].name = "Cinnamon"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 5
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 0.1
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 1.6
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 0.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 1.1
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 1
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 packet (2 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-036
InstanceOf: NutritionProduct
Title: "Cookies"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Cookies"
* category[0].text = "dessert"
* instance[0].name = "Cookies"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 148
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 2.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 20.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 7.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 115
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 packet (30 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-037
InstanceOf: NutritionProduct
Title: "Chocolate"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Chocolate"
* category[0].text = "dessert"
* instance[0].name = "Chocolate"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 214
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 2.5
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 24.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 12.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 1.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 30
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 bar (40 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-038
InstanceOf: NutritionProduct
Title: "Cake"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Cake"
* category[0].text = "dessert"
* instance[0].name = "Cake"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 257
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 3.5
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 38.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 10.5
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 1.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 240
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (70 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "thermostabilized"

Instance: artemis-039
InstanceOf: NutritionProduct
Title: "Candy-coated almonds"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Candy-coated almonds"
* category[0].text = "dessert"
* instance[0].name = "Candy-coated almonds"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 190
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 4.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 22.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 10.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 2.0
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 20
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 packet (38 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "ready-to-eat"

Instance: artemis-040
InstanceOf: NutritionProduct
Title: "Cobbler"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Cobbler"
* category[0].text = "dessert"
* instance[0].name = "Cobbler"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 299
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 3.0
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 52.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 9.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 2.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 210
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (130 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "thermostabilized"

Instance: artemis-041
InstanceOf: NutritionProduct
Title: "Pudding"
Usage: #example
* insert SyntheticExample
* status = #active
* code.text = "Pudding"
* category[0].text = "dessert"
* instance[0].name = "Pudding"
* note[0].text = "Published Artemis II example menu item; serving size and macronutrient values are representative USDA/NASA spaceflight estimates for simulation."
* nutrient[0].item.concept = http://snomed.info/sct#226887002 "Energy (observable entity)"
* nutrient[0].item.concept.text = "Energy (calories)"
* nutrient[0].amount[0].numerator.value = 126
* nutrient[0].amount[0].numerator.unit = "kcal"
* nutrient[0].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[0].amount[0].numerator.code = #kcal
* nutrient[0].amount[0].denominator.value = 1
* nutrient[0].amount[0].denominator.unit = "serving"
* nutrient[1].item.concept = http://snomed.info/sct#88878007 "Protein (substance)"
* nutrient[1].item.concept.text = "Protein"
* nutrient[1].amount[0].numerator.value = 2.5
* nutrient[1].amount[0].numerator.unit = "g"
* nutrient[1].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[1].amount[0].numerator.code = #g
* nutrient[1].amount[0].denominator.value = 1
* nutrient[1].amount[0].denominator.unit = "serving"
* nutrient[2].item.concept = http://snomed.info/sct#2331003 "Carbohydrate (substance)"
* nutrient[2].item.concept.text = "Total Carbohydrate"
* nutrient[2].amount[0].numerator.value = 23.0
* nutrient[2].amount[0].numerator.unit = "g"
* nutrient[2].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[2].amount[0].numerator.code = #g
* nutrient[2].amount[0].denominator.value = 1
* nutrient[2].amount[0].denominator.unit = "serving"
* nutrient[3].item.concept = http://snomed.info/sct#256674009 "Fat (substance)"
* nutrient[3].item.concept.text = "Total Fat"
* nutrient[3].amount[0].numerator.value = 3.0
* nutrient[3].amount[0].numerator.unit = "g"
* nutrient[3].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[3].amount[0].numerator.code = #g
* nutrient[3].amount[0].denominator.value = 1
* nutrient[3].amount[0].denominator.unit = "serving"
* nutrient[4].item.concept = http://snomed.info/sct#116272000 "Dietary fiber (substance)"
* nutrient[4].item.concept.text = "Dietary Fiber"
* nutrient[4].amount[0].numerator.value = 0.5
* nutrient[4].amount[0].numerator.unit = "g"
* nutrient[4].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[4].amount[0].numerator.code = #g
* nutrient[4].amount[0].denominator.value = 1
* nutrient[4].amount[0].denominator.unit = "serving"
* nutrient[5].item.concept = http://snomed.info/sct#39972003 "Sodium (substance)"
* nutrient[5].item.concept.text = "Sodium"
* nutrient[5].amount[0].numerator.value = 165
* nutrient[5].amount[0].numerator.unit = "mg"
* nutrient[5].amount[0].numerator.system = "http://unitsofmeasure.org"
* nutrient[5].amount[0].numerator.code = #mg
* nutrient[5].amount[0].denominator.value = 1
* nutrient[5].amount[0].denominator.unit = "serving"
* characteristic[0].type.text = "Serving Size"
* characteristic[0].valueString = "1 pouch (110 g)"
* characteristic[1].type.text = "Preparation Method"
* characteristic[1].valueString = "thermostabilized"
