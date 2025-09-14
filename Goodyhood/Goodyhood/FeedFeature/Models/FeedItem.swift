//
//  FeedItem.swift
//  Goodyhood
//
//  Created by Kacper Kita on 14/09/2025.
//


import Foundation

// Model reprezentujący pojedynczy element na liście ofert.
// Zgodny z Codable na przyszłość, gdy będziemy pobierać dane z API.
// Zgodny z Identifiable, aby łatwo używać go w ForEach w SwiftUI.
struct FeedItem: Codable, Equatable, Identifiable {
    let id: UUID
    let title: String
    let subtitle: String
    let imageUrl: URL? // Na razie opcjonalne, bo nie mamy prawdziwych obrazków
}

// Rozszerzenie dostarczające mockowe dane na potrzeby developmentu i preview.
extension FeedItem {
    static let mockItems: [FeedItem] = [
        FeedItem(id: UUID(), title: "Ręcznie robiona ceramika", subtitle: "Unikalne wyroby ceramiczne", imageUrl: nil),
        FeedItem(id: UUID(), title: "Rzeźby w drewnie na zamówienie", subtitle: "Misternie wykonane wzory", imageUrl: nil),
        FeedItem(id: UUID(), title: "Lokalny miód", subtitle: "Czysty, lokalny miód", imageUrl: nil),
        FeedItem(id: UUID(), title: "Ser rzemieślniczy", subtitle: "Wybór serów dla smakoszy", imageUrl: nil),
        FeedItem(id: UUID(), title: "Odzież vintage", subtitle: "Jedyne w swoim rodzaju perełki", imageUrl: nil),
        FeedItem(id: UUID(), title: "Meble z odzysku", subtitle: "Odnowione meble", imageUrl: nil)
    ]
}
