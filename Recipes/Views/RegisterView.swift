//
//  RegisterView.swift
//  Recipes
//
//  Created by beyondorigins on 07.12.2025.
//

import SwiftUI

struct RegisterView : View {
    @StateObject private var viewModel = RegisterViewModel()
    
    var body : some View {
        VStack {
            HeaderView(title: "Register", subtitle: "Start your culinary journey", angle: -15, background: Color(UIColor.systemBrown))
            Form {
                if !viewModel.errorMessage.isEmpty {
                    Text(viewModel.errorMessage)
                        .foregroundColor(.red)
                }
                
                TextField("Username", text: $viewModel.username)
                    .textFieldStyle(DefaultTextFieldStyle())
                    .autocorrectionDisabled()
                    .autocapitalization(.none)
                
                TextField("Email", text: $viewModel.email)
                    .textFieldStyle(DefaultTextFieldStyle())
                    .autocorrectionDisabled()
                    .autocapitalization(.none)
                    .keyboardType(.emailAddress)
                
                SecureField("Password", text: $viewModel.password)
                    .textFieldStyle(DefaultTextFieldStyle())
                
                Button("Create Account") {
                    viewModel.register()
                }
            }
        }
    }
}

#Preview {
    RegisterView()
}
