import SwiftUI
#sourceLocation(file: "C:\\Users\\kszon\\Documents\\CoZjemy\\CoZjemy\\Meal.swift", line: 1)
//
//  Meal.swift
//  CoZjemy
//
//  Created by kszon on 26.11.2026.
//

import Foundation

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

    init(from decoder: Decoder) throws {
        let data = try [String: String?](from: decoder)

        idMeal = data["idMeal"] ?? nil
        strMeal = data["strMeal"] ?? nil
        strCategory = data["strCategory"] ?? nil
        strInstructions = data["strInstructions"] ?? nil
        strMealThumb = data["strMealThumb"] ?? nil

        ingredients = (1...20).compactMap { index in
            guard let name = data["strIngredient\(index)"] ?? nil,
                  !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
                return nil
            }

            let measure = (data["strMeasure\(index)"] ?? nil) ?? ""

            return Ingredient(
                id: index,
                name: name,
                measure: measure
            )
        }
    }
}
#sourceLocation()
