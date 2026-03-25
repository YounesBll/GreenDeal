//
//  HomeView.swift
//  GreenDeal
//
//  Created by Younes Bahloul on 2026-03-25.
//

import SwiftUI

struct HomeView: View {
    // Initialisation du ViewModel pour gérer les données [cite: 13]
    @StateObject private var viewModel = AnnonceViewModel()
    
    // État pour contrôler l'affichage du formulaire d'ajout
    @State private var showingAddSheet = false
    
    var body: some View {
        NavigationView {
            ZStack {
                // Fond personnalisé blanc cassé #F8F9FA
                Color("AppBackground")
                    .ignoresSafeArea()
                
                ScrollView {
                    LazyVStack(spacing: 15) {
                        // Boucle sur les annonces de test [cite: 140-141]
                        ForEach(viewModel.annonces) { annonce in
                            NavigationLink(destination: AnnonceDetailView(annonce: annonce)) {
                                AnnonceCardView(annonce: annonce)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("GreenDeal")
            .toolbar {
                // Bouton pour filtrer les annonces
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { /* Logique de filtre à venir */ }) {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                            .foregroundColor(Color("PrimaryGreen"))
                    }
                }
                
                // NOUVEAU : Bouton pour ajouter une annonce
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddSheet = true }) {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(Color("PrimaryGreen"))
                            .font(.title3)
                    }
                }
            }
            // Affiche le formulaire de publication en superposition
            .sheet(isPresented: $showingAddSheet) {
                AddAnnonceView()
            }
        }
    }
}

#Preview {
    HomeView()
}
