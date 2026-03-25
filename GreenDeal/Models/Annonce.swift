//
//  Annonce.swift
//  GreenDeal
//
//  Created by Younes Bahloul on 2026-03-25.
//

import Foundation

// Enumération pour le type de transaction
enum TransactionType: String, Codable, CaseIterable {
    case vente = "Vente"
    case echange = "Échange"
    case don = "Don"
}

// Enumération pour le statut de l'annonce
enum AnnonceStatus: String, Codable {
    case active = "Active"
    case vendue = "Vendue"
    case expiree = "Expirée"
}

// Structure principale de l'annonce
struct Annonce: Identifiable, Codable {
    var id = UUID() // Identifiant unique (PK)
    var titre: String
    var description: String
    var prix: Double? // Optionnel car peut être nul si c'est un don
    var typeTransaction: TransactionType
    var statut: AnnonceStatus = .active
    var datePublication = Date()
    var idUtilisateur: UUID
    var idCategorie: UUID
    
    // Propriété calculée pour afficher le prix proprement
    var prixAffiche: String {
        if typeTransaction == .don {
            return "Gratuit"
        } else if let p = prix {
            return String(format: "%.2f $", p)
        } else {
            return "À discuter"
        }
    }
}
