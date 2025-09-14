//
//  ProfileView.swift
//  Goodyhood
//
//  Created by Kacper Kita on 14/09/2025.
//


import SwiftUI
import ComposableArchitecture

// Placeholder dla widoku Profilu
struct ProfileView: View {
    
    let store: StoreOf<ProfileFeature>
    
    var body: some View {
        NavigationStack {
            Text("Profil Użytkownika")
                .navigationTitle("Profil")
        }
    }
}
