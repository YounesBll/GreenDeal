//
//  SplashView.swift
//  GreenDeal
//
//  Created by Younes Bahloul on 2026-03-25.
//

import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    @State private var size = 0.8
    @State private var opacity = 0.5
    
    var body: some View {
        if isActive {
            // Une fois l'animation finie, on va vers l'écran principal
            LoginView()
        } else {
            ZStack {
                // Ton fond vert forêt configuré dans les Assets
                Color("PrimaryGreen")
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    // Logo (Utilise une icône système en attendant ton vrai logo)
                    Image(systemName: "leaf.fill")
                        .font(.system(size: 100))
                        .foregroundColor(.white)
                    
                    Text("GreenDeal")
                        .font(.system(size: 45, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                    
                    Text("La plateforme d'échange du Cégep")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.8))
                }
                .scaleEffect(size)
                .opacity(opacity)
                .onAppear {
                    // Petite animation de démarrage
                    withAnimation(.easeIn(duration: 1.0)) {
                        self.size = 1.0
                        self.opacity = 1.0
                    }
                }
            }
            .onAppear {
                // On attend 2.5 secondes avant de passer à l'app
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    withAnimation {
                        self.isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    SplashView()
}
