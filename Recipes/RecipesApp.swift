//
//  RecipesApp.swift
//  Recipes
//
//  Created by beyondorigins on 07.12.2025.
//

import SwiftUI
import FirebaseCore

@main
struct RecipesApp: App {
    init() {
        FirebaseApp.configure()
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
