//
//  MainView.swift
//  Goodyhood
//
//  Created by Kacper Kita on 14/09/2025.
//


import SwiftUI
import ComposableArchitecture

struct MainView: View {
    
    @Bindable var store: StoreOf<MainFeature>
    @State var search: String = ""
    
    var body: some View {
        TabView(selection: $store.selectedTab.sending(\.selectedTabChanged)) {
            Tab("Feed", systemImage: "house", value: MainFeature.State.Tab.feed) {
                FeedView(
                    store: store.scope(state: \.feed, action: \.feed)
                )
            }
            
            Tab("Messages", systemImage: "message", value: MainFeature.State.Tab.messages) {
                MessagesView(
                    store: store.scope(state: \.messages, action: \.messages)
                )
            }
            
            Tab("Profile", systemImage: "person", value: MainFeature.State.Tab.profile) {
                ProfileView(
                    store: store.scope(state: \.profile, action: \.profile)
                )
            }
            
            Tab(value: MainFeature.State.Tab.search, role: .search) {
                NavigationStack {
                    Text("Search Tab")
                }
            }
        }
        .searchable(text: $search)
        .tabBarMinimizeBehavior(.onScrollDown)
    }
}

#Preview {
    MainView(
        store: Store(initialState: MainFeature.State()) {
            MainFeature()
        }
    )
}
