import SwiftUI
#sourceLocation(file: "C:\\Users\\kszon\\Documents\\CoZjemy\\CoZjemy\\Recipe.swift", line: 1)
//
//  Recipe.swift
//  CoZjemy
//
//  Created by kszon on 26.11.2026.
//

import SwiftUI

import SwiftUI

struct Recipe: View {
    let meal: Meal

    var body: some View {
        VStack {
            Text(meal.strMeal ?? "Brak danych")
                .font(.title)
                Text(meal.strInstructions ?? "Brak danych")

        }
        .navigationTitle("Przepis")
    }
}

          
            
 



#sourceLocation()
