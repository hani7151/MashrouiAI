import SwiftUI

struct FinancialView: View {
    @EnvironmentObject var appState: AppState
    @State private var projectName = ""
    @State private var result = ""
    @State private var isLoading = false
    @State private var showResult = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    VStack(spacing: 15) {
                        Text("احسب أرباح مشروعك 📊")
                            .font(.headline)
                        
                        TextField("اسم أو نوع المشروع", text: $projectName)
                            .textFieldStyle(.roundedBorder)
                            .environment(\.layoutDirection, .rightToLeft)
                        
                        Button(action: calculateFinancials) {
                            HStack {
                                if isLoading { ProgressView().tint(.white) }
                                Text(isLoading ? "جاري الحساب..." : "احسب الآن 💰")
                                    .font(.headline)
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(LinearGradient(
                                colors: [.green, .blue],
                                startPoint: .leading,
                                endPoint: .trailing))
                            .cornerRadius(15)
                        }
                        .disabled(projectName.isEmpty || isLoading)
                    }
                    .padding()
                    .background(.white)
                    .cornerRadius(15)
                    .shadow(radius: 3)
                    .padding(.horizontal)
                    
                    if showResult {
                        VStack(alignment: .trailing) {
                            Text("التحليل المالي 📈")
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
            .background(Color(.systemGroupedBackground))
            .navigationTitle("الماليات 💰")
        }
    }
    
    func calculateFinancials() {
        isLoading = true
        showResult = false
        
        let prompt = """
        أنت مستشار مالي خبير. احسب التالي لمشروع "\(projectName)":
        - رأس المال المتاح: \(appState.userProfile.capital) ريال
        - المدينة: \(appState.userProfile.city)
        
        اذكر:
        1. تكاليف التأسيس التقديرية
        2. التكاليف التشغيلية الشهرية
        3. الإيرادات المتوقعة
        4. نقطة التعادل
        5. توقع الأرباح لـ 12 شهر
        
        أجب بالعربية بشكل منظم ومختصر.
        """
        
        Task {
            do {
                let response = try await AIService.shared.sendMessage(prompt: prompt)
                await MainActor.run {
                    result = response
                    showResult = true
                    isLoading = false
                }
            } catch {
                await MainActor.run {
                    result = "حدث خطأ، حاول مرة أخرى"
                    showResult = true
                    isLoading = false
                }
            }
        }
    }
}
