//
//  Recipe.swift
//  CoZjemy
//
//  Created by kszon on 26.11.2026.
//

import SwiftUI

struct Recipe: View {
    let meal: Meal

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: URL(string: meal.strMealThumb ?? "")) { image in
                    image.resizable().scaledToFit()
                } placeholder: {
                    ProgressView()
                }

                Text(meal.strMeal ?? "Brak danych")
                    .font(.title)

                Text("Składniki")
                    .font(.headline)

                ForEach(meal.ingredients) { ingredient in
                    Text("• \(ingredient.name) – \(ingredient.measure)")
                }

                Text("Przygotowanie")
                    .font(.headline)

                Text(meal.strInstructions ?? "Brak danych")
            }
            .padding()
        }
        .navigationTitle("Przepis")
    }
}
