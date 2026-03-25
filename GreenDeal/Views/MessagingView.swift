//
//  MessagingView.swift
//  GreenDeal
//
//  Created by Younes Bahloul on 2026-03-25.
//

import SwiftUI

struct MessagePreview: Identifiable {
    let id = UUID()
    let expediteur: String
    let dernierMessage: String
    let date: String
    let lu: Bool
}

struct MessagingView: View {
    // Données fictives pour le Livrable 2
    let conversations = [
        MessagePreview(expediteur: "Jean-Pierre", dernierMessage: "Est-ce que le livre est toujours dispo ?", date: "10:30", lu: false),
        MessagePreview(expediteur: "Marie-Eve", dernierMessage: "Parfait, on se voit devant la cafétéria.", date: "Hier", lu: true),
        MessagePreview(expediteur: "Service Support", dernierMessage: "Votre annonce a été validée.", date: "Lun.", lu: true)
    ]
    
    var body: some View {
        NavigationView {
            List(conversations) { convo in
                NavigationLink(destination: Text("Discussion avec \(convo.expediteur)")) {
                    HStack(spacing: 15) {
                        // Avatar
                        ZStack {
                            Circle()
                                .fill(Color("SecondaryGreen").opacity(0.2))
                                .frame(width: 50, height: 50)
                            Text(String(convo.expediteur.prefix(1)))
                                .fontWeight(.bold)
                                .foregroundColor(Color("PrimaryGreen"))
                        }
                        
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                Text(convo.expediteur)
                                    .fontWeight(convo.lu ? .regular : .bold)
                                Spacer()
                                Text(convo.date)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            
                            Text(convo.dernierMessage)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                                .lineLimit(1)
                        }
                        
                        if !convo.lu {
                            Circle()
                                .fill(Color("PrimaryGreen"))
                                .frame(width: 10, height: 10)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
            .listStyle(PlainListStyle())
            .navigationTitle("Messages")
        }
    }
}

#Preview {
    MessagingView()
}
