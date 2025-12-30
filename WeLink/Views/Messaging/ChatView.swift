import SwiftUI

struct ChatView: View {
    let conversation: Conversation
    @StateObject private var viewModel = ChatViewModel()
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Custom Header
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(Color(hex: "2D493A"))
                    }
                    
                    // User Info
                    HStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(Color(hex: "2D493A").opacity(0.1))
                                .frame(width: 40, height: 40)
                            
                            Text(String(conversation.otherUserName.prefix(1)))
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(Color(hex: "2D493A"))
                        }
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text(conversation.otherUserName)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.primary)
                            
                            Text("Online")
                                .font(.system(size: 12))
                                .foregroundColor(.green)
                        }
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        // More options
                    }) {
                        Image(systemName: "ellipsis")
                            .font(.system(size: 18))
                            .foregroundColor(Color(hex: "2D493A"))
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color(.systemBackground))
                .shadow(color: .black.opacity(0.1), radius: 1, x: 0, y: 1)
                
                // Messages List
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(viewModel.currentMessages) { message in
                                MessageBubble(message: message)
                                    .id(message.id)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    }
                    .onAppear {
                        scrollToBottom(proxy: proxy)
                    }
                    .onChange(of: viewModel.currentMessages.count) { _ in
                        scrollToBottom(proxy: proxy)
                    }
                }
                
                // Message Input
                messageInputView
            }
            .navigationBarHidden(true)
        }
    }
    
    private var messageInputView: some View {
        HStack(spacing: 12) {
            // Text Input
            HStack {
                TextField("Type a message...", text: $viewModel.newMessageText, axis: .vertical)
                    .textFieldStyle(PlainTextFieldStyle())
                    .lineLimit(1...4)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                
                Button(action: {
                    // Attach file
                }) {
                    Image(systemName: "paperclip")
                        .font(.system(size: 16))
                        .foregroundColor(.gray)
                }
                .padding(.trailing, 8)
            }
            .background(Color(.systemGray6))
            .cornerRadius(20)
            
            // Send Button
            Button(action: {
                viewModel.sendMessage()
            }) {
                Image(systemName: "arrow.up.circle.fill")
                    .font(.system(size: 32))
                    .foregroundColor(viewModel.newMessageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? .gray : Color(hex: "2D493A"))
            }
            .disabled(viewModel.newMessageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
    }
    
    private func scrollToBottom(proxy: ScrollViewReader) {
        if let lastMessage = viewModel.currentMessages.last {
            withAnimation(.easeOut(duration: 0.3)) {
                proxy.scrollTo(lastMessage.id, anchor: .bottom)
            }
        }
    }
}

struct MessageBubble: View {
    let message: Message
    
    var body: some View {
        HStack {
            if message.isFromCurrentUser {
                Spacer(minLength: 60)
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text(message.content)
                        .font(.system(size: 16))
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(Color(hex: "2D493A"))
                        .cornerRadius(18)
                    
                    Text(formatTime(message.timestamp))
                        .font(.system(size: 11))
                        .foregroundColor(.secondary)
                }
            } else {
                VStack(alignment: .leading, spacing: 4) {
                    Text(message.content)
                        .font(.system(size: 16))
                        .foregroundColor(.primary)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(Color(.systemGray6))
                        .cornerRadius(18)
                    
                    Text(formatTime(message.timestamp))
                        .font(.system(size: 11))
                        .foregroundColor(.secondary)
                }
                
                Spacer(minLength: 60)
            }
        }
    }
    
    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

#if DEBUG
struct ChatView_Previews: PreviewProvider {
    static var previews: some View {
        ChatView(
            conversation: Conversation(
                id: "1",
                user1Id: "current_user",
                user2Id: "user_1",
                createdAt: Date(),
                lastMessage: "Hello there!",
                lastMessageDate: Date(),
                unreadCount: 0,
                otherUserName: "Zahraa Mohammad",
                otherUserAvatar: nil
            )
        )
    }
}
#endif