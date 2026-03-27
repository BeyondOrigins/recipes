//
//  ContentView.swift
//  Recipes
//
//  Created by beyondorigins on 07.12.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = MainViewModel()
    
    var body: some View {
        if viewModel.isSignedIn && !viewModel.currentUserId.isEmpty {
            TabView {
                AccountView(userId: viewModel.currentUserId)
                    .tabItem {
                        Label("Account", systemImage: "person.circle")
                    }
            }
            
        }
        else {
            TabView {
                        LoginView()
                            .tabItem {
                                Label("Login", systemImage: "person.circle")
                            }
                        RegisterView()
                            .tabItem {
                                Label("Register", systemImage: "person.badge.plus")
                            }
                    }
        }
    }
}

#Preview {
    ContentView()
}
