//
//  ContentView.swift
//  GreenDeal
//
//  Created by Younes Bahloul on 2026-03-25.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        // Le conteneur principal qui gère la barre d'onglets en bas
        TabView {
            
            // 1. Onglet Accueil : Affiche le fil d'annonces
            HomeView()
                .tabItem {
                    Label("Accueil", systemImage: "house.fill")
                }
            
            // 2. Onglet Favoris : Articles sauvegardés
            // Note : Crée le fichier FavoritesView.swift pour remplacer ce texte
            FavoritesView()
                .tabItem {
                    Label("Favoris", systemImage: "heart.fill")
                }
            
            // 3. Onglet Messagerie : Discussions entre étudiants
            MessagingView()
                .tabItem {
                    Label("Messages", systemImage: "message.fill")
                }
            
            // 4. Onglet Profil : Gestion du compte et mes annonces
            ProfileView()
                .tabItem {
                    Label("Profil", systemImage: "person.fill")
                }
        }
        // Applique ta couleur "Vert Forêt" (#2D6A4F) aux icônes actives
        .accentColor(Color("PrimaryGreen"))
    }
}

#Preview {
    MainTabView()
}
