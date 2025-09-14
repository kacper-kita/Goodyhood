import Foundation
import ComposableArchitecture

@Reducer
struct FeedFeature {

    // MARK: - State
    @ObservableState
    struct State: Equatable {
        var items: IdentifiedArrayOf<FeedItem> = []
        var searchText: String = ""
    }

    // MARK: - Action
    // Przywracamy konformację do `BindableAction` dla nowoczesnej obsługi searchText.
    enum Action: ViewAction, BindableAction {
        case view(View)
        case binding(BindingAction<State>)
        
        enum View {
            case onAppear
            case itemTapped(FeedItem.ID)
            case menuButtonTapped
        }
    }

    // MARK: - Reducer
    // ZMIANA: Jawne podanie typów `State` i `Action` zamiast `ReducerOf<Self>`.
    // To częste obejście błędu "Circular reference" w Xcode.
    var body: some Reducer<State, Action> {
        // Dodajemy `BindingReducer` do automatycznej obsługi bindowań.
        BindingReducer()
        
        Reduce<State, Action> { state, action in
            switch action {
            case .view(let viewAction):
                switch viewAction {
                case .onAppear:
                    // W przyszłości będzie tu trigger do ładowania danych
                    return .none

                case .itemTapped(let id):
                    guard let item = state.items[id: id] else { return .none }
                    print("Item tapped: \(item.title)")
                    return .none

                case .menuButtonTapped:
                    print("Menu button tapped.")
                    return .none
                }
                
            case .binding(\.searchText):
                print("DUPA")
                return .none
                
            default: return .none
            }
        }
    }
}
