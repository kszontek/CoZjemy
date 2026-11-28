//
//  Recipe.swift
//  CoZjemy
//
//  Created by kszon on 26.11.2026.
//

import SwiftUI
import Kingfisher

struct Recipe: View {
    let meal: Meal

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {//odstęp 16 iedfzy e;elemtanmi i alignemt wyrownanie leading czyli do lewej
                KFImage(URL(string: meal.strMealThumb ?? "")) // Url () zaminienia string na url wyamga tego string: ze przyjmuje strong meal ktory ejst juz aminieony na string a kfi iamge po rpsotu juz wusetla orbaz z url
                    .placeholder { ProgressView() } //.placeholder to modyfukator z kingfisher ktory ptya co poakzac zanim zdjecie sie pobeirze czyliProgressView() gotowy elemnt od swift kręcące kółko
                    .resizable()//pzowala zmieci rozmiar i dostossowuje rozmiar do calego okna
                    .scaledToFit()//dopasuj bez zniekształcania zachwouje swoje  proporcje obrazu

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
