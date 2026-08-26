import SwiftUI

struct OnboardingView: View {
    @ObservedObject var store: ProfileStore
    @State private var page = 0
    @State private var first = "", last = "", email = "", phone = ""

    var body: some View {
        VStack(spacing: 18) {
            Text("LITTLE LEMON").font(.system(size: 28, weight: .bold)).foregroundStyle(.orange)
            TabView(selection: $page) {
                intro.tag(0)
                details.tag(1)
                preferences.tag(2)
            }.tabViewStyle(.page).indexViewStyle(.page(backgroundDisplayMode: .always))
            Button(page == 2 ? "Get Started" : "Next") {
                if page < 2 { withAnimation { page += 1 } }
                else if !first.isEmpty && !last.isEmpty && !email.isEmpty { store.profile = UserProfile(firstName: first, lastName: last, email: email, phone: phone, loggedIn: true) }
            }.buttonStyle(.borderedProminent).tint(.orange).disabled(page == 2 && (first.isEmpty || last.isEmpty || email.isEmpty))
        }.padding()
    }
    private var intro: some View { VStack(spacing: 20) { Text("Welcome to Little Lemon").font(.largeTitle.bold()); Text("Fresh Mediterranean food, made with love and delivered to your table.").multilineTextAlignment(.center); Text("Swipe through the three pages to set up your profile.").foregroundStyle(.secondary) } }
    private var details: some View { VStack(spacing: 12) { Text("Your details").font(.title.bold()); TextField("First name", text: $first).textFieldStyle(.roundedBorder); TextField("Last name", text: $last).textFieldStyle(.roundedBorder); TextField("Email", text: $email).textFieldStyle(.roundedBorder).keyboardType(.emailAddress); TextField("Phone", text: $phone).textFieldStyle(.roundedBorder).keyboardType(.phonePad) } }
    private var preferences: some View { VStack(spacing: 18) { Text("Almost ready!").font(.title.bold()); Image(systemName: "fork.knife.circle.fill").font(.system(size: 80)).foregroundStyle(.orange); Text("Save your profile and explore our menu of Mediterranean favorites.").multilineTextAlignment(.center) } }
}
