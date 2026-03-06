import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            ProjectsView()
                .tabItem {
                    Label("مشاريعي", systemImage: "briefcase.fill")
                }
                .tag(0)
            
            AICoachView()
                .tabItem {
                    Label("AI Coach", systemImage: "brain.head.profile")
                }
                .tag(1)
            
            FinancialView()
                .tabItem {
                    Label("الماليات", systemImage: "chart.line.uptrend.xyaxis")
                }
                .tag(2)
            
            ProfileView()
                .tabItem {
                    Label("حسابي", systemImage: "person.fill")
                }
                .tag(3)
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
}

