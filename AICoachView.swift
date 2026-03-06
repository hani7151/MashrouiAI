import SwiftUI

struct AICoachView: View {
    @State private var messages: [ChatMessage] = []
    @State private var inputText = ""
    @State private var isLoading = false
    
    var body: some View {
        NavigationView {
            VStack {
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 15) {
                            if messages.isEmpty {
                                VStack(spacing: 15) {
                                    Text("🤖")
                                        .font(.system(size: 60))
                                    Text("مرحباً! أنا مساعدك الذكي")
                                        .font(.headline)
                                    Text("اسألني عن مشروعك وسأساعدك")
                                        .foregroundColor(.secondary)
                                }
                                .padding(.top, 50)
                            }
                            
                            ForEach(messages) { message in
                                MessageBubble(message: message)
                                    .id(message.id)
                            }
                            
                            if isLoading {
                                HStack {
                                    ProgressView()
                                    Text("جاري التفكير...")
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                        .padding()
                    }
                    .onChange(of: messages.count) { _ in
                        if let last = messages.last {
                            proxy.scrollTo(last.id, anchor: .bottom)
                        }
                    }
                }
                
                // Input
                HStack {
                    TextField("اسألني أي شيء...", text: $inputText)
                        .textFieldStyle(.roundedBorder)
                        .environment(\.layoutDirection, .rightToLeft)
                    
                    Button(action: sendMessage) {
                        Image(systemName: "paperplane.fill")
                            .foregroundColor(.white)
                            .padding(10)
                            .background(inputText.isEmpty ? .gray : .blue)
                            .cornerRadius(10)
                    }
                    .disabled(inputText.isEmpty || isLoading)
                }
                .padding()
            }
            .navigationTitle("AI Coach 🤖")
        }
    }
    
    func sendMessage() {
        let userMessage = ChatMessage(content: inputText, isUser: true)
        messages.append(userMessage)
        let prompt = inputText
        inputText = ""
        isLoading = true
        
        Task {
            do {
                let response = try await AIService.shared.sendMessage(prompt: prompt)
                await MainActor.run {
                    messages.append(ChatMessage(content: response, isUser: false))
                    isLoading = false
                }
            } catch {
                await MainActor.run {
                    messages.append(ChatMessage(content: "حدث خطأ، حاول مرة أخرى", isUser: false))
                    isLoading = false
                }
            }
        }
    }
}

struct MessageBubble: View {
    let message: ChatMessage
    
    var body: some View {
        HStack {
            if message.isUser { Spacer() }
            
            Text(message.content)
                .padding()
                .background(message.isUser ? Color.blue : Color(.systemGray5))
                .foregroundColor(message.isUser ? .white : .primary)
                .cornerRadius(15)
                .multilineTextAlignment(message.isUser ? .trailing : .leading)
            
            if !message.isUser { Spacer() }
        }
    }
}

