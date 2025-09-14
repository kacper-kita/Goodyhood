//
//  GoodyhoodApp.swift
//  Goodyhood
//
//  Created by Kacper Kita on 14/09/2025.
//

import SwiftUI
import ComposableArchitecture

@main
struct GoodyhoodApp: App {
    private let store: StoreOf<MainFeature>
    
    init() {
        store = Store(initialState: MainFeature.State(), reducer: { MainFeature() })
    }
    
    var body: some Scene {
        WindowGroup {
            MainView(store: store)
        }
    }
}
