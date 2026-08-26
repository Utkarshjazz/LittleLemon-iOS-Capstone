import SwiftUI

struct ProfileView: View {
    @ObservedObject var store: ProfileStore
    @Environment(\.dismiss) private var dismiss
    @State private var first = "", last = "", email = "", phone = ""
    var body: some View { Form { Section("Personal details") { TextField("First name", text: $first); TextField("Last name", text: $last); TextField("Email", text: $email); TextField("Phone", text: $phone) }
        Section { Button("Save changes") { store.profile.firstName = first; store.profile.lastName = last; store.profile.email = email; store.profile.phone = phone; dismiss() }.buttonStyle(.borderedProminent)
            Button("Log out", role: .destructive) { store.logout() }
        } }.navigationTitle("Profile").onAppear { first = store.profile.firstName; last = store.profile.lastName; email = store.profile.email; phone = store.profile.phone }
    }
}
