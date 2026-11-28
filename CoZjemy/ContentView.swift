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

    Picker("Kategoria", selection: $filter) {//Picker to gotowy element SwiftUI od Apple do wybierania jednej opcji z kilku.
        Text("Wszystkie").tag("all")
        Text("Kurczak").tag("Chicken")
        Text("Wołowina").tag("Beef")
        Text("Makarony").tag("Pasta")
        Text("Wegetariańskie").tag("Vegetarian")
    }
   // .pickerStyle(.menu)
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
            .onReceive(NotificationCenter.default.publisher(for: .deviceDidShake)) { _ in //NotificationCenter tyablica ogloszen domyslna //onreceive nasluchuje  czy  .deviceDidShake anda wiadomsoc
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
            if filter == "all" {
                meal = await APIService().randomMeal()                    // bez filtra: losuj z całej bazy
            } else {
                meal = await APIService().randomMeal(category: filter)    // z filtrem: losuj z kategorii
            }

            if meal != nil {
                showRecipe = true
            }
        }
    }
}

#Preview {
    ContentView()
}