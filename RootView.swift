import SwiftUI

struct RootView: View {
    @StateObject private var store = ProfileStore()
    var body: some View {
        NavigationStack { if store.profile.loggedIn { HomeView(store: store) } else { OnboardingView(store: store) } }
    }
}
