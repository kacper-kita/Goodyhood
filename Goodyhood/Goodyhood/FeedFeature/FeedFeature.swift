import Foundation
import ComposableArchitecture

@Reducer
struct FeedFeature {

    // MARK: - State
    @ObservableState
    struct State: Equatable {
        var items: IdentifiedArrayOf<FeedItem> = []
    }

    // MARK: - Action
    enum Action: ViewAction {
        case view(View)
        
        enum View {
            case onAppear
            case itemTapped(FeedItem.ID)
            case menuButtonTapped
        }
    }

    // MARK: - Reducer
    var body: some Reducer<State, Action> {        
        Reduce<State, Action> { state, action in
            switch action {
            case .view(let viewAction):
                switch viewAction {
                case .onAppear:
                    state.items.append(contentsOf: FeedItem.mockItems)
                    return .none

                case .itemTapped(let id):
                    guard let item = state.items[id: id] else { return .none }
                    print("Item tapped: \(item.title)")
                    return .none

                case .menuButtonTapped:
                    print("Menu button tapped.")
                    return .none
                }
                
            default: return .none
            }
        }
    }
}
