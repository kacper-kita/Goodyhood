//
//  FeedView.swift
//  Goodyhood
//
//  Created by Kacper Kita on 14/09/2025.
//


import SwiftUI
import ComposableArchitecture

@ViewAction(for: FeedFeature.self)
struct FeedView: View {
    
    // Store jest źródłem prawdy dla naszego widoku.
    // Obserwuje zmiany w stanie i pozwala wysyłać akcje do reducera.
    @Bindable var store: StoreOf<FeedFeature>

    // Definicja siatki z dwiema kolumnami.
    private let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    // Iterujemy po elementach ze stanu w store.
                    ForEach(store.items) { item in
                        // Używamy przycisku, aby móc obsłużyć dotknięcie elementu.
                        Button(action: {
                            send(.itemTapped(item.id))
                        }) {
                            FeedItemView(item: item)
                        }
                    }
                }
                .padding()
            }
        
            .navigationTitle("Goodyhood")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(
                text: $store.searchText,
                prompt: "Szukaj lokalnych rękodzieł"
            )
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Filters", systemImage: "info") {
                        send(.menuButtonTapped)
                    }
                }
                
            }
        }
    }
}

// MARK: - SwiftUI Preview
#Preview {
    FeedView(
        store: Store(
            initialState: FeedFeature.State(
                items: IdentifiedArray(uniqueElements: FeedItem.mockItems)
            )
        ) {
            FeedFeature()
        }
    )
}
