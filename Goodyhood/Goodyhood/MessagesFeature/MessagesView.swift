//
//  MessagesView.swift
//  Goodyhood
//
//  Created by Kacper Kita on 14/09/2025.
//


import SwiftUI
import ComposableArchitecture

// Placeholder dla widoku Wiadomości
struct MessagesView: View {
    
    let store: StoreOf<MessagesFeature>
    
    var body: some View {
        NavigationStack {
            Text("Wiadomości")
                .navigationTitle("Wiadomości")
        }
    }
}
