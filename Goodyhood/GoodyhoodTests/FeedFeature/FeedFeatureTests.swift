//
//  FeedFeatureTests.swift
//  Goodyhood
//
//  Created by Kacper Kita on 14/09/2025.
//


import ComposableArchitecture
import Testing
@testable import Goodyhood // Upewnij się, że nazwa targetu aplikacji jest poprawna

@MainActor
struct FeedFeatureTests {

    @Test
    func testSearchQueryChanged() async {
        // Przygotowanie `TestStore` z początkowym stanem.
        let store = TestStore(initialState: FeedFeature.State()) {
            FeedFeature()
        }

        // Wysyłamy akcję zmiany tekstu w wyszukiwarce.
        await store.send(.searchQueryChanged("Ceramika")) {
            // Weryfikujemy, czy stan zmienił się zgodnie z oczekiwaniami.
            $0.searchText = "Ceramika"
        }
    }
    
    @Test
    func testItemTapped() async {
        // Przygotowanie stanu z jednym mockowym elementem.
        let mockItem = FeedItem.mockItems[0]
        let initialState = FeedFeature.State(
            items: IdentifiedArray(uniqueElements: [mockItem])
        )
        
        let store = TestStore(initialState: initialState) {
            FeedFeature()
        }

        // Sprawdzamy, czy wysłanie akcji dotknięcia nie zmienia stanu,
        // ponieważ na razie nie ma zaimplementowanej żadnej logiki poza printem.
        await store.send(.itemTapped(mockItem.id))
    }
}
