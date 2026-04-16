import SwiftUI

struct ChatView: View
{
    @State private var messages: [ChatMessage] =
    [
        ChatMessage(
            content: "Hey there! 👋 I'm your LopesEat assistant. Ask me anything about meals, nutrition, or your diet plan!",
            isUser: false,
            timestamp: Date()
        ),
    ]
    @State private var inputText = ""
    @State private var isTyping = false
    @FocusState private var inputFocused: Bool

    var body: some View
    {
        NavigationStack
        {
            VStack(spacing: 0)
            {
                messageList
                inputBar
            }
            .background(Theme.background)
            .navigationTitle("Chat")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    // MARK: - Messages

    private var messageList: some View
    {
        ScrollViewReader
        { proxy in
            ScrollView
            {
                LazyVStack(spacing: 12)
                {
                    ForEach(messages)
                    { message in
                        messageBubble(message)
                            .id(message.id)
                    }

                    if isTyping
                    {
                        typingIndicator
                            .id("typing")
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
            .onChange(of: messages.count)
            { _, _ in
                withAnimation
                {
                    proxy.scrollTo(messages.last?.id, anchor: .bottom)
                }
            }
            .onChange(of: isTyping)
            { _, typing in
                if typing
                {
                    withAnimation
                    {
                        proxy.scrollTo("typing", anchor: .bottom)
                    }
                }
            }
        }
    }

    private func messageBubble(_ message: ChatMessage) -> some View
    {
        HStack
        {
            if message.isUser { Spacer(minLength: 60) }

            Text(message.content)
                .font(.system(size: 15))
                .foregroundStyle(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(message.isUser ? Theme.primaryPurple : Theme.botBubble)
                .clipShape(RoundedRectangle(cornerRadius: 18))

            if !message.isUser { Spacer(minLength: 60) }
        }
    }

    private var typingIndicator: some View
    {
        HStack
        {
            HStack(spacing: 4)
            {
                ForEach(0..<3, id: \.self)
                { i in
                    Circle()
                        .fill(Color.white.opacity(0.7))
                        .frame(width: 8, height: 8)
                        .offset(y: isTyping ? -4 : 4)
                        .animation(
                            .easeInOut(duration: 0.5)
                            .repeatForever()
                            .delay(Double(i) * 0.15),
                            value: isTyping
                        )
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Theme.botBubble)
            .clipShape(RoundedRectangle(cornerRadius: 18))

            Spacer(minLength: 60)
        }
    }

    // MARK: - Input

    private var inputBar: some View
    {
        VStack(spacing: 0)
        {
            Divider()

            HStack(spacing: 12)
            {
                TextField("Ask me anything…", text: $inputText)
                    .font(.system(size: 16))
                    .padding(12)
                    .background(Theme.chipDefault)
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    .focused($inputFocused)

                Button
                {
                    sendMessage()
                } label: {
                    Image(systemName: "paperplane.fill")
                        .font(.system(size: 18))
                        .foregroundStyle(.white)
                        .frame(width: 44, height: 44)
                        .background(inputText.trimmingCharacters(in: .whitespaces).isEmpty
                                    ? Theme.primaryPurple.opacity(0.4) : Theme.primaryPurple)
                        .clipShape(Circle())
                }
                .disabled(inputText.trimmingCharacters(in: .whitespaces).isEmpty)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(Theme.card)
        }
    }

    // MARK: - Logic

    private func sendMessage()
    {
        let text = inputText.trimmingCharacters(in: .whitespaces)
        guard !text.isEmpty else { return }

        messages.append(ChatMessage(content: text, isUser: true, timestamp: Date()))
        inputText = ""
        inputFocused = false

        isTyping = true
        let delay = Double.random(in: 1.0...2.2)
        DispatchQueue.main.asyncAfter(deadline: .now() + delay)
        {
            isTyping = false
            let response = MockData.botResponses.randomElement()
                ?? "I'm not sure about that — let me look into it!"
            messages.append(ChatMessage(content: response, isUser: false, timestamp: Date()))
        }
    }
}

#Preview
{
    ChatView()
        .environmentObject(AppState())
}
