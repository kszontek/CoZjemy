import SwiftUI
#sourceLocation(file: "C:\\Users\\kszon\\Documents\\CoZjemy\\CoZjemy\\APIService.swift", line: 1)
//
//  APIService.swift
//  CoZjemy
//
//  Created by kszon on 26.11.2026.
//

import Foundation

import FoundationNetworking
struct APIService {
    func randomMeal() async -> Meal? {
        let url = URL(string: "https://www.themealdb.com/api/json/v1/1/random.php")!

        guard let (data, _) = try? await URLSession.shared.data(from: url) else {
            return nil
        }

        let response = try? JSONDecoder().decode(Meals.self, from: data)

        return response?.meals?.first
    }
}
#sourceLocation()
