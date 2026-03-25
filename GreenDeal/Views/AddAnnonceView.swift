//
//  AddAnnonceView.swift
//  GreenDeal
//
//  Created by Younes Bahloul on 2026-03-25.
//

import SwiftUI
import PhotosUI // Obligatoire pour le sélecteur de photos

struct AddAnnonceView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = AnnonceViewModel()
    
    // États pour le formulaire
    @State private var titre = ""
    @State private var description = ""
    @State private var prix = ""
    @State private var selectedType: TransactionType = .vente
    @State private var selectedPhotoItem: PhotosPickerItem? = nil
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Informations générales")) {
                    TextField("Titre de l'annonce", text: $titre)
                    
                    Picker("Catégorie", selection: .constant("Livres")) {
                        Text("Livres").tag("Livres")
                        Text("Électronique").tag("Électronique")
                        Text("Vêtements").tag("Vêtements")
                    }
                    
                    TextEditor(text: $description)
                        .frame(height: 100)
                        .overlay(
                            Group {
                                if description.isEmpty {
                                    Text("Description détaillée...")
                                        .foregroundColor(.gray)
                                        .padding(.leading, 5)
                                }
                            }, alignment: .topLeading
                        )
                }
                
                Section(header: Text("Transaction")) {
                    Picker("Type", selection: $selectedType) {
                        ForEach(TransactionType.allCases, id: \.self) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    
                    if selectedType == .vente {
                        TextField("Prix ($)", text: $prix)
                            .keyboardType(.decimalPad)
                    }
                }
                
                Section(header: Text("Média")) {
                    PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                        Label("Ajouter une photo", systemImage: "photo.badge.plus")
                            .foregroundColor(Color("PrimaryGreen"))
                    }
                }
                
                Button(action: {
                    // Logique de publication à venir dans le Livrable 3
                    dismiss()
                }) {
                    Text("Publier l'annonce")
                        .frame(maxWidth: .infinity)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                .listRowBackground(Color("PrimaryGreen"))
            }
            .navigationTitle("Nouvelle annonce")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Annuler") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    AddAnnonceView()
}
