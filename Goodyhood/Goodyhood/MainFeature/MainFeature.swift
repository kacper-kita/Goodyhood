//
//  MainFeature.swift
//  Goodyhood
//
//  Created by Kacper Kita on 14/09/2025.
//


import Foundation
import ComposableArchitecture

@Reducer
struct MainFeature {
    
    // MARK: - State
    @ObservableState
    struct State: Equatable {
        var selectedTab: Tab = .feed
        
        var feed = FeedFeature.State()
        var messages = MessagesFeature.State()
        var profile = ProfileFeature.State()
        
        enum Tab {
            case feed, messages, profile, search
        }
    }
    
    // MARK: - Action
    enum Action {
        case selectedTabChanged(State.Tab)
        
        case feed(FeedFeature.Action)
        case messages(MessagesFeature.Action)
        case profile(ProfileFeature.Action)
    }
    
    // MARK: - Reducer
    var body: some Reducer<State, Action> {
        Reduce<State, Action> { state, action in
            switch action {
            case .selectedTabChanged(let tab):
                state.selectedTab = tab
                return .none
                
            default: return .none
            }
        }
        
        Scope(state: \.feed, action: \.feed) {
            FeedFeature()
        }
        Scope(state: \.messages, action: \.messages) {
            MessagesFeature()
        }
        Scope(state: \.profile, action: \.profile) {
            ProfileFeature()
        }
    }
}
