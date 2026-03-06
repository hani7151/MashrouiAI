import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        NavigationView {
            List {
                Section("معلوماتي") {
                    ProfileRow(icon: "💰", title: "رأس المال", value: "\(appState.userProfile.capital) ريال")
                    ProfileRow(icon: "📍", title: "المدينة", value: appState.userProfile.city)
                    ProfileRow(icon: "💼", title: "الخبرة", value: appState.userProfile.experience)
                    ProfileRow(icon: "🎯", title: "نوع المشروع", value: appState.userProfile.projectType)
                    ProfileRow(icon: "💵", title: "الهدف الشهري", value: "\(appState.userProfile.monthlyGoal) ريال")
                }
                
                Section {
                    Button(action: {
                        appState.isOnboardingComplete = false
                    }) {
                        HStack {
                            Image(systemName: "arrow.counterclockwise")
                            Text("إعادة الإعداد")
                        }
                        .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle("حسابي 👤")
            .environment(\.layoutDirection, .rightToLeft)
        }
    }
}

struct ProfileRow: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(icon)
            Text(title)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.medium)
        }
    }
}

