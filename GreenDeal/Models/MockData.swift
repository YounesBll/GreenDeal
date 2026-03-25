//
//  MockData.swift
//  GreenDeal
//
//  Created by Younes Bahloul on 2026-03-25.
//

import Foundation

extension Annonce {
    // Une liste d'exemples pour remplir tes vues [cite: 140-141]
    static let exemples: [Annonce] = [
        Annonce(
            titre: "Livre Programmation Swift",
            description: "Livre complet pour apprendre Swift 6. État neuf.",
            prix: 25.00,
            typeTransaction: .vente,
            idUtilisateur: UUID(),
            idCategorie: UUID()
        ),
        Annonce(
            titre: "Calculatrice TI-84 Plus",
            description: "Idéal pour les cours de mathématiques au Cégep.",
            prix: 60.00,
            typeTransaction: .vente,
            idUtilisateur: UUID(),
            idCategorie: UUID()
        ),
        Annonce(
            titre: "Notes de cours - Philo",
            description: "Je donne mes notes de la session dernière.",
            prix: nil, // [cite: 195]
            typeTransaction: .don,
            idUtilisateur: UUID(),
            idCategorie: UUID()
        ),
        Annonce(
            titre: "Échange de manettes PS5",
            description: "Cherche manette bleue contre ma manette blanche.",
            prix: nil,
            typeTransaction: .echange,
            idUtilisateur: UUID(),
            idCategorie: UUID()
        )
    ]
}
