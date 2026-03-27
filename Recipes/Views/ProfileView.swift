//
//  ProfileView.swift
//  Recipes
//
//  Created by beyondorigins on 08.12.2025.
//

import SwiftUI
import FirebaseFirestore
import FirebaseAuth

struct ProfileView : View {
    @StateObject private var viewModel = ProfileViewModel()
    
    @FirestoreQuery private var users: [User]
    @FirestoreQuery private var recipes: [Recipe]
    @FirestoreQuery private var notes: [RecipeCloudNote]
    
    private let userId: String
    
    var currentUserProfile: Bool {
        return userId == Auth.auth().currentUser?.uid
    }
    
    init(userId: String) {
        self.userId = userId
        self._users = FirestoreQuery(
            collectionPath: "users"
        )
        self._recipes = FirestoreQuery(collectionPath: "users/\(userId)/recipes")
        self._notes = FirestoreQuery(collectionPath: "recipeCloudNotes")
    }
    
    var body : some View {
        Text("Profile")
    }
    
    private var posts: [Recipe] {
        var result: [Recipe] = []
        recipes.forEach{recipe in
            if notes.contains(where: {$0.recipe.id == recipe.id && recipe.createdById.lowercased() == userId.lowercased()}) {
                result.append(recipe)
            }
        }
        return result
    }
}

#Preview {
    ProfileView(userId: "123")
}
