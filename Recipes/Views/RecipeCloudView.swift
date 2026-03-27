//
//  RecipesCloudView.swift
//  Recipes
//
//  Created by beyondorigins on 08.12.2025.
//

import SwiftUI

struct RecipeCloudView : View {
    @StateObject private var viewModel = RecipeCloudViewModel()
    
    let userId: String
    
    var body : some View {
        Text("Recipe Cloud")
    }
}

#Preview {
    RecipeCloudView(userId: "123")
}
