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

    @State private var filter = "all"
    @State private var ingredient = ""

    var body: some View {
        NavigationStack {
            VStack {
                VStack(alignment: .leading, spacing: 15) {
                     Text("Filtry")
        .font(.headline)
        .bold()

    Picker("Kategoria", selection: $filter) {
        Text("Wszystkie").tag("all")
        Text("Kurczak").tag("Chicken")
        Text("Wołowina").tag("Beef")
        Text("Makarony").tag("Pasta")
        Text("Wegetariańskie").tag("Vegetarian")
    }
    .pickerStyle(.menu)
}
 .padding()
.frame(maxWidth: .infinity, alignment: .leading)
.background(Color.gray.opacity(0.1))
.cornerRadius(15)

                Image(systemName: "info.circle")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Potrząśnij, aby wylosować przepis")

                Button("Losuj przepis") {
                    randomize()
                }


                Spacer()
            }
            .padding()
            .navigationTitle("Co zjemy?").navigationBarTitleDisplayMode(.large)
            .onReceive(NotificationCenter.default.publisher(for: .deviceDidShake)) { _ in
                randomize()
            }
            .navigationDestination(isPresented: $showRecipe) {
                if let meal = meal {
                    Recipe(meal: meal)
                }
            }
        }
    }

    func randomize() {
        Task {
            for _ in 0..<10 {
                meal = await APIService().randomMeal()

                if meal != nil {
                    if filter == "all" || meal?.strCategory == filter {
                        showRecipe = true
                        return
                    }
                }
            }

            print("Nie znaleziono przepisu")
        }
    }
}

#Preview {
    ContentView()
}