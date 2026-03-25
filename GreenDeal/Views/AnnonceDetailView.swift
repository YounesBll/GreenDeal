//
//  AnnonceDetailView.swift
//  GreenDeal
//
//  Created by Younes Bahloul on 2026-03-25.
//

import SwiftUI

struct AnnonceDetailView: View {
    let annonce: Annonce // Reçoit l'annonce sélectionnée
    
    @State private var showingReportAlert = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // 1. Image de l'annonce [cite : 5.2.4]
                ZStack {
                    Rectangle()
                        .fill(Color("SecondaryGreen").opacity(0.1))
                        .frame(height: 300)
                    
                    Image(systemName: "photo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100)
                        .foregroundColor(Color("PrimaryGreen"))
                }
                
                VStack(alignment: .leading, spacing: 10) {
                    // 2. Titre et Prix [cite : Table 2 : Annonce]
                    HStack {
                        Text(annonce.titre)
                            .font(.title)
                            .fontWeight(.bold)
                        Spacer()
                        Text(annonce.prixAffiche)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(Color("PrimaryGreen"))
                    }
                    
                    // 3. Badges (Type et Catégorie)
                    HStack {
                        Text(annonce.typeTransaction.rawValue)
                            .font(.caption)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Color("SecondaryGreen").opacity(0.2))
                            .cornerRadius(8)
                        
                        Text("Catégorie") // À lier dynamiquement plus tard
                            .font(.caption)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(8)
                    }
                    
                    Divider().padding(.vertical, 10)
                    
                    // 4. Description détaillée [cite : 5.2.4]
                    Text("Description")
                        .font(.headline)
                    Text(annonce.description)
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    Divider().padding(.vertical, 10)
                    
                    // 5. Infos Vendeur [cite : 3.1 Acteurs]
                    HStack {
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .frame(width: 50, height: 50)
                            .foregroundColor(.gray)
                        
                        VStack(alignment: .leading) {
                            Text("Étudiant du Cégep")
                                .fontWeight(.medium)
                            Text("Membre depuis 2025")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .padding(.horizontal)
                
                // 6. BOUTONS D'ACTION [cite : 5.2.4]
                VStack(spacing: 12) {
                    // Bouton principal pour contacter
                    Button(action: { /* Action pour ouvrir la messagerie */ }) {
                        Label("Contacter le vendeur", systemImage: "message.fill")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color("PrimaryGreen"))
                            .cornerRadius(12)
                    }
                    
                    // Bouton secondaire pour signaler (Rouge Alerte #D62828)
                    Button(action: { showingReportAlert = true }) {
                        Label("Signaler cette annonce", systemImage: "exclamationmark.triangle.fill")
                            .font(.subheadline)
                            .foregroundColor(Color(hex: "D62828")) // Ta couleur d'alerte [cite : 5.1]
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                    }
                }
                .padding()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        // Alerte de confirmation pour le signalement [cite : 5.2.4]
        .alert("Signaler l'annonce", isPresented: $showingReportAlert) {
            Button("Annuler", role: .cancel) { }
            Button("Signaler", role: .destructive) {
                print("Annonce \(annonce.id) signalée")
            }
        } message: {
            Text("Voulez-vous vraiment signaler cette annonce pour non-respect de la charte de la communauté ?")
        }
    }
}

// Extension pour gérer les couleurs Hexa comme défini dans ton cahier [cite : 5.1]
extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        var rgbValue: UInt64 = 0
        scanner.scanHexInt64(&rgbValue)
        let r = Double((rgbValue & 0xFF0000) >> 16) / 255.0
        let g = Double((rgbValue & 0x00FF00) >> 8) / 255.0
        let b = Double((rgbValue & 0x0000FF)) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}

#Preview {
    NavigationView {
        AnnonceDetailView(annonce: Annonce.exemples[0])
    }
}
