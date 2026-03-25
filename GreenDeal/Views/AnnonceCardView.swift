//
//  AnnonceCardView.swift
//  GreenDeal
//
//  Created by Younes Bahloul on 2026-03-25.
//

import SwiftUI

struct AnnonceCardView: View {
    let annonce: Annonce
    
    var body: some View {
        HStack(spacing: 15) {
            // Placeholder pour l'image
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color("SecondaryGreen").opacity(0.2))
                    .frame(width: 80, height: 80)
                
                Image(systemName: "photo")
                    .foregroundColor(Color("PrimaryGreen"))
            }
            
            VStack(alignment: .leading, spacing: 5) {
                Text(annonce.titre)
                    .font(.headline)
                    .foregroundColor(Color("1C1C1E")) // Noir Apple
                
                Text(annonce.typeTransaction.rawValue)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(Color("SecondaryGreen").opacity(0.3))
                    .cornerRadius(5)
                
                Text(annonce.prixAffiche)
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(Color("PrimaryGreen")) // Vert forêt
            }
            
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    AnnonceCardView(annonce: Annonce.exemples[0])
        .padding()
}
