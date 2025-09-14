//
//  ProfileFeature.swift
//  Goodyhood
//
//  Created by Kacper Kita on 14/09/2025.
//


import Foundation
import ComposableArchitecture

// Placeholder dla funkcji Profilu
@Reducer
struct ProfileFeature {
    
    @ObservableState
    struct State: Equatable {}
    
    enum Action {}
    
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            return .none
        }
    }
}
