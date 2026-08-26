import Foundation

struct UserProfile: Codable {
    var firstName: String
    var lastName: String
    var email: String
    var phone: String
    var loggedIn: Bool

    static let empty = UserProfile(firstName: "", lastName: "", email: "", phone: "", loggedIn: false)
}

final class ProfileStore: ObservableObject {
    @Published var profile: UserProfile { didSet { save() } }
    private let key = "littleLemonProfile"

    init() {
        if let data = UserDefaults.standard.data(forKey: key), let value = try? JSONDecoder().decode(UserProfile.self, from: data) { profile = value }
        else { profile = .empty }
    }
    func save() { if let data = try? JSONEncoder().encode(profile) { UserDefaults.standard.set(data, forKey: key) } }
    func logout() { profile = .empty; UserDefaults.standard.removeObject(forKey: key) }
}
