import SwiftUI

struct ProjectsView: View {
    @EnvironmentObject var appState: AppState
    @State private var isLoading = false
    @State private var result = ""
    @State private var showResult = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        // Header Card
                        VStack(spacing: 10) {
                            Text("مرحباً بك! 👋")
                                .font(.title2.bold())
                            Text("رأس مالك: \(appState.userProfile.capital) ريال")
                                .foregroundColor(.secondary)
                            Text("المدينة: \(appState.userProfile.city)")
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.white)
                        .cornerRadius(15)
                        .shadow(radius: 3)
                        .padding(.horizontal)
                        
                        // Generate Button
                        Button(action: generateProjects) {
                            HStack {
                                if isLoading {
                                    ProgressView()
                                        .tint(.white)
                                } else {
                                    Image(systemName: "wand.and.stars")
                                }
                                Text(isLoading ? "جاري التحليل..." : "اقترح لي مشاريع 🚀")
                                    .font(.headline)
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(colors: [.blue, .purple],
                                             startPoint: .leading,
                                             endPoint: .trailing)
                            )
                            .cornerRadius(15)
                            .padding(.horizontal)
                        }
                        .disabled(isLoading)
                        
                        // Results
                        if showResult {
                            VStack(alignment: .trailing, spacing: 10) {
                                Text("المشاريع المقترحة 💡")
                                    .font(.headline)
                                    .frame(maxWidth: .infinity, alignment: .trailing)
                                
                                Text(result)
                                    .multilineTextAlignment(.trailing)
                                    .environment(\.layoutDirection, .rightToLeft)
                            }
                            .padding()
                            .background(.white)
                            .cornerRadius(15)
                            .shadow(radius: 3)
                            .padding(.horizontal)
                        }
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("مشاريعي 💼")
        }
    }
    
    func generateProjects() {
        isLoading = true
        showResult = false
        
        Task {
            do {
                let response = try await AIService.shared.generateProjectPlan(
                    profile: appState.userProfile
                )
                await MainActor.run {
                    result = response
                    showResult = true
                    isLoading = false
                }
            } catch {
                await MainActor.run {
                    result = "حدث خطأ: \(error.localizedDescription)"
                    showResult = true
                    isLoading = false
                }
            }
        }
    }
}

