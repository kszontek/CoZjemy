import SwiftUI
#sourceLocation(file: "C:\\Users\\kszon\\Documents\\CoZjemy\\CoZjemy\\ContentView.swift", line: 1)
//
//  ContentView.swift
//  CoZjemy
//
//  Created by kszon on 26.11.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var meal: Meal?
    @State private var showRecipe = false

    var body: some View {
        NavigationStack {
            VStack {
                Image(systemName: "info.circle")
                    .imageScale(.large)
                    .foregroundStyle(.tint)

                Text("Potrząśnij, aby wylosować przepis")

                Button("Losuj przepis") {
                    randomize()
                }
            }
            .padding()
            .navigationDestination(isPresented: $showRecipe) {
                if let meal = meal {
                    Recipe(meal: meal)
                }
            }
        }
    }

    func randomize() {
        Task {
            meal = await APIService().randomMeal()

            if meal != nil {
                showRecipe = true
            }
        }
    }
}

          
                 
 
#sourceLocation()
