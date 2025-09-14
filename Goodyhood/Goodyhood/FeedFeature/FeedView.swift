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
    
    @Bindable var store: StoreOf<FeedFeature>

    private let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(store.items) { item in
                        Button(action: {
                            send(.itemTapped(item.id))
                        }) {
                            FeedItemView(item: item)
                        }
                    }
                }
                .padding()
            }
            .onAppear {
                send(.onAppear)
            }
            .navigationTitle("Lokalne rękodziała")
            .toolbar {
                ToolbarItem {
                    Button("Add", systemImage: "plus") {
//                        send(.addButtonTapped)
                    }
                }
                
                ToolbarSpacer(.flexible)
                
                ToolbarItem {
                    Button("Filters", systemImage: "line.3.horizontal.decrease") {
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
