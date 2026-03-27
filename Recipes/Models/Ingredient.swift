//
//  Ingredient.swift
//  Recipes
//
//  Created by beyondorigins on 08.12.2025.
//

import Foundation

struct Ingredient : Codable, Identifiable, Hashable {
    let id: String
    var title: String
    var quantity: Int
    var foodQualityType: Int
}
