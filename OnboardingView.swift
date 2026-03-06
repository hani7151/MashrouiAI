import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var appState: AppState
    @State private var step = 0
    @State private var capital = ""
    @State private var city = ""
    @State private var experience = ""
    @State private var projectType = "أونلاين"
    @State private var monthlyGoal = ""
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue, .purple],
                          startPoint: .topLeading,
                          endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Text("مشروعي AI 🚀")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)
                
                // Progress
                ProgressView(value: Double(step), total: 4)
                    .tint(.white)
                    .padding(.horizontal)
                
                VStack(spacing: 20) {
                    switch step {
                    case 0:
                        questionView(
                            title: "كم رأس مالك؟ 💰",
                            placeholder: "مثال: 10000",
                            text: $capital,
                            suffix: "ريال"
                        )
                    case 1:
                        questionView(
                            title: "في أي مدينة؟ 📍",
                            placeholder: "مثال: الرياض",
                            text: $city,
                            suffix: ""
                        )
                    case 2:
                        questionView(
                            title: "ما خبرتك؟ 💼",
                            placeholder: "مثال: تسويق، برمجة، طبخ",
                            text: $experience,
                            suffix: ""
                        )
                    case 3:
                        VStack(spacing: 15) {
                            Text("نوع المشروع؟ 🎯")
                                .font(.title2.bold())
                                .foregroundColor(.white)
                            
                            HStack {
                                typeButton("أونلاين 💻", type: "أونلاين")
                                typeButton("ميداني 🏪", type: "ميداني")
                            }
                        }
                    case 4:
                        questionView(
                            title: "هدفك الشهري؟ 🎯",
                            placeholder: "مثال: 5000",
                            text: $monthlyGoal,
                            suffix: "ريال"
                        )
                    default:
                        EmptyView()
                    }
                }
                .padding()
                .background(.ultraThinMaterial)
                .cornerRadius(20)
                .padding(.horizontal)
                
                Button(action: nextStep) {
                    Text(step == 4 ? "ابدأ الآن 🚀" : "التالي")
                        .font(.headline)
                        .foregroundColor(.blue)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.white)
                        .cornerRadius(15)
                        .padding(.horizontal)
                }
            }
        }
    }
    
    func questionView(title: String, placeholder: String, text: Binding<String>, suffix: String) -> some View {
        VStack(spacing: 15) {
            Text(title)
                .font(.title2.bold())
                .foregroundColor(.white)
            
            HStack {
                TextField(placeholder, text: text)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.default)
                if !suffix.isEmpty {
                    Text(suffix)
                        .foregroundColor(.white)
                }
            }
        }
    }
    
    func typeButton(_ title: String, type: String) -> some View {
        Button(action: { projectType = type }) {
            Text(title)
                .font(.headline)
                .foregroundColor(projectType == type ? .blue : .white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(projectType == type ? .white : .clear)
                .overlay(RoundedRectangle(cornerRadius: 12).stroke(.white))
                .cornerRadius(12)
        }
    }
    
    func nextStep() {
        if step < 4 {
            step += 1
        } else {
            appState.userProfile = UserProfile(
                capital: capital,
                city: city,
                experience: experience,
                projectType: projectType,
                monthlyGoal: monthlyGoal
            )
            appState.isOnboardingComplete = true
        }
    }
}

