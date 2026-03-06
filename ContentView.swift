import SwiftUI

@main
struct مشروعيAIApp: App {
    @StateObject private var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
        }
    }
}

struct ContentView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        if appState.isOnboardingComplete {
            HomeView()
        } else {
            OnboardingView()
        }
    }
}

