//
//  LoginView.swift
//  GreenDeal
//
//  Created by Younes Bahloul on 2026-03-25.
//

import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var isLoggedIn = false // Pour simuler la connexion
    
    var body: some View {
        if isLoggedIn {
            MainTabView() // Direction l'app une fois connecté
        } else {
            NavigationView {
                VStack(spacing: 25) {
                    // Logo et Titre
                    VStack(spacing: 10) {
                        Image(systemName: "leaf.fill")
                            .font(.system(size: 60))
                            .foregroundColor(Color("PrimaryGreen"))
                        
                        Text("Bienvenue sur GreenDeal")
                            .font(.title2)
                            .fontWeight(.bold)
                    }
                    .padding(.top, 50)
                    
                    // Formulaire
                    VStack(spacing: 15) {
                        TextField("Courriel institutionnel", text: $email)
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(10)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                        
                        SecureField("Mot de passe", text: $password)
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    
                    // Bouton Connexion
                    Button(action: { isLoggedIn = true }) {
                        Text("Se connecter")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color("PrimaryGreen"))
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    
                    // Lien vers Inscription
                    NavigationLink(destination: SignupView()) {
                        Text("Pas encore de compte ? **S'inscrire**")
                            .foregroundColor(Color("PrimaryGreen"))
                            .font(.subheadline)
                    }
                    
                    Spacer()
                }
                .navigationBarHidden(true)
            }
        }
    }
}
