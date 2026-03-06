import Foundation

class AppState: ObservableObject {
    @Published var isOnboardingComplete: Bool = false
    @Published var userProfile: UserProfile = UserProfile()
    @Published var projects: [Project] = []
}

struct UserProfile {
    var capital: String = ""
    var city: String = ""
    var experience: String = ""
    var projectType: String = ""
    var monthlyGoal: String = ""
}

struct Project: Identifiable {
    var id = UUID()
    var name: String
    var description: String
    var plan: String
    var financials: String
    var marketing: String
}

struct ChatMessage: Identifiable {
    var id = UUID()
    var content: String
    var isUser: Bool
}

