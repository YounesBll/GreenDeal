//
//  AnnonceViewModel.swift
//  GreenDeal
//
//  Created by Younes Bahloul on 2026-03-25.
//

import Foundation

// ObservableObject permet à SwiftUI de surveiller les changements
class AnnonceViewModel: ObservableObject {
    // @Published avertit la vue dès que la liste change
    @Published var annonces: [Annonce] = []
    
    init() {
        fetchAnnonces()
    }
    
    // Pour le Livrable 2, on utilise nos données de test [cite: 46]
    func fetchAnnonces() {
        self.annonces = Annonce.exemples
    }
}
