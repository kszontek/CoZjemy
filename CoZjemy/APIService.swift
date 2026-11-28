//
//  APIService.swift
//  CoZjemy
//
//  Created by kszon on 26.11.2026.
//

import Foundation

struct APIService {
    let base = "https://www.themealdb.com/api/json/v1/1/"

    // Pomocnik: pobiera adres z API i zwraca listę przepisów.
    // Gdy coś się nie uda (brak internetu, zły JSON), zwraca pustą listę.
   func download(path: String) async -> [Meal] {
    let url = URL(string: base + path)!

    do {
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(Meals.self, from: data)
        return response.meals ?? []
    } catch {
        print("Błąd pobierania: \(error)")
        return []
    }
}

    // Losowy przepis z całej bazy.
    func randomMeal() async -> Meal? {
        await download(path: "random.php").first
    }

    // Losowy przepis z wybranej kategorii.
    func randomMeal(category: String) async -> Meal? {
        let list = await download(path: "filter.php?c=\(category)")              // 1. lista przepisów z kategorii
        guard let id = list.randomElement()?.idMeal else { return nil }  // 2. losujemy jeden i bierzemy jego id
        return await download(path: "lookup.php?i=\(id)").first                // 3. pobieramy pełny przepis
    }
}