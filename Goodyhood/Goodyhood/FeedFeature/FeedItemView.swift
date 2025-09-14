//
//  FeedItemView.swift
//  Goodyhood
//
//  Created by Kacper Kita on 14/09/2025.
//


import SwiftUI

struct FeedItemView: View {
    let item: FeedItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Placeholder dla obrazka
            Rectangle()
                .fill(.secondary.opacity(0.2)) // Używamy kolorów z Design Systemu
                .aspectRatio(1, contentMode: .fit)
                .cornerRadius(12) // Używamy stałych z Design Systemu

            Text(item.title)
                .font(.headline) // Używamy stylów czcionek z Design Systemu
                .foregroundColor(.primary)
                .multilineTextAlignment(.leading)

            Text(item.subtitle)
                .font(.subheadline) // Używamy stylów czcionek z Design Systemu
                .foregroundColor(.secondary)
                .multilineTextAlignment(.leading)
        }
        // Zapewniamy, że cała komórka jest wyrównana do góry.
        .frame(maxHeight: .infinity, alignment: .top)
    }
}


// MARK: - SwiftUI Preview
#Preview {
    FeedItemView(item: FeedItem.mockItems[0])
        .padding()
        .previewLayout(.sizeThatFits)
}
