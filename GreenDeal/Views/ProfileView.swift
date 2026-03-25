//
//  ProfileView.swift
//  GreenDeal
//
//  Created by Younes Bahloul on 2026-03-25.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color("AppBackground") // #F8F9FA
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    // Section En-tête (Photo et Infos)
                    VStack {
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .frame(width: 100, height: 100)
                            .foregroundColor(Color("PrimaryGreen"))
                        
                        Text("Younes Bahloul") // Donnée statique pour le Livrable 2
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text("étudiant@cegepvalleyfield.ca")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .padding(.top)

                    // Liste des options
                    List {
                        Section(header: Text("Mon Activité")) {
                            NavigationLink(destination: Text("Mes annonces actives")) {
                                Label("Mes annonces", systemImage: "list.bullet.rectangle")
                            }
                            NavigationLink(destination: Text("Historique des échanges")) {
                                Label("Historique", systemImage: "clock.arrow.circlepath")
                            }
                        }
                        
                        Section(header: Text("Préférences")) {
                            NavigationLink(destination: Text("Paramètres de notification")) {
                                Label("Notifications", systemImage: "bell.fill")
                            }
                            NavigationLink(destination: Text("Charte d'utilisation")) {
                                Label("Sécurité et Éthique", systemImage: "shield.checkered")
                            }
                        }
                        
                        Section {
                            Button(action: { /* Déconnexion */ }) {
                                Label("Déconnexion", systemImage: "arrow.right.circle.fill")
                                    .foregroundColor(.red)
                            }
                        }
                    }
                    .listStyle(InsetGroupedListStyle())
                }
            }
            .navigationTitle("Mon Profil")
        }
    }
}

#Preview {
    ProfileView()
}
