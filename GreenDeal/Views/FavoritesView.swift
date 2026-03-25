//
//  FavoritesView.swift
//  GreenDeal
//
//  Created by Younes Bahloul on 2026-03-25.
//

import SwiftUI

struct FavoritesView: View {
    var body: some View {
        NavigationView {
            VStack {
                Image(systemName: "heart.circle")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .foregroundColor(Color("PrimaryGreen").opacity(0.5))
                
                Text("Vous n'avez pas encore de favoris.")
                    .font(.headline)
                    .foregroundColor(.gray)
                    .padding()
            }
            .navigationTitle("Mes Favoris")
        }
    }
}
