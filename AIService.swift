import Foundation

class AIService {
    static let shared = AIService()
    private let apiKey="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"   // ضع مفتاحك هنا
    private let apiURL = "https://api.anthropic.com/v1/messages"
    
    func sendMessage(prompt: String) async throws -> String {
        var request = URLRequest(url: URL(string: apiURL)!)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        request.setValue("2023-06-01", forHTTPHeaderField: "anthropic-version")
        
        let body: [String: Any] = [
            "model": "claude-opus-4-6",
            "max_tokens": 1024,
            "messages": [
                ["role": "user", "content": prompt]
            ]
        ]
        
        request.httpBody = try JSONSerialization.data(withJSONObject: body)
        
        let (data, _) = try await URLSession.shared.data(for: request)
        
        if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
           let content = json["content"] as? [[String: Any]],
           let text = content.first?["text"] as? String {
            return text
        }
        
        return "حدث خطأ، حاول مرة أخرى"
    }
    
    func generateProjectPlan(profile: UserProfile) async throws -> String {
        let prompt = """
        أنت مستشار أعمال خبير. بناءً على المعلومات التالية، اقترح 3 مشاريع مناسبة:
        - رأس المال: \(profile.capital) ريال
        - المدينة: \(profile.city)
        - الخبرة: \(profile.experience)
        - نوع المشروع: \(profile.projectType)
        - الهدف الشهري: \(profile.monthlyGoal) ريال
        
        لكل مشروع اذكر:
        1. اسم المشروع
        2. وصف مختصر
        3. التكاليف التقديرية
        4. الأرباح المتوقعة
        5. خطة 90 يوم للبدء
        
        أجب باللغة العربية بشكل منظم.
        """
        return try await sendMessage(prompt: prompt)
    }
}

