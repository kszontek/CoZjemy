//
//  Meal.swift
//  CoZjemy
//
//  Created by kszon on 26.11.2026.
//

import Foundation

struct Meals: Decodable {
    let meals: [Meal]?
}

struct Ingredient: Identifiable {
    let id: Int
    let name: String
    let measure: String
}

struct Meal: Decodable {
    let idMeal: String?
    let strMeal: String?
    let strCategory: String?
    let strInstructions: String?
    let strMealThumb: String?

    let ingredients: [Ingredient]

    // https://stackoverflow.com/questions/64265867/how-to-parse-json-using-custom-decoder-init-with-incrementing-keys-in-swift
    init(from decoder: Decoder) throws {
        let data = try [String: String?](from: decoder)

        idMeal = data["idMeal"] ?? nil
        strMeal = data["strMeal"] ?? nil
        strCategory = data["strCategory"] ?? nil
        strInstructions = data["strInstructions"] ?? nil
        strMealThumb = data["strMealThumb"] ?? nil

        var ingredientsArray: [Ingredient] = []

        for i in 1...20 {
            let name = (data["strIngredient\(i)"] ?? nil) ?? ""
            let measure = (data["strMeasure\(i)"] ?? nil) ?? ""

            if !name.isEmpty {
                ingredientsArray.append(
                    Ingredient(id: i, name: name, measure: measure)
                )
            }
        }

        ingredients = ingredientsArray
    }
}