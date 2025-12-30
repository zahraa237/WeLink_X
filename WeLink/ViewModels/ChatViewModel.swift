import Foundation
import SwiftUI

class ChatViewModel: ObservableObject {
    @Published var conversations: [Conversation] = []
    @Published var currentMessages: [Message] = []
    @Published var newMessageText: String = ""
    
    init() {
        loadSampleConversations()
        loadSampleMessages()
    }
    
    private func loadSampleConversations() {
        conversations = [
            Conversation(
                id: "1",
                user1Id: "current_user",
                user2Id: "user_1",
                createdAt: Date().addingTimeInterval(-86400),
                lastMessage: "How can I help you?",
                lastMessageDate: Date().addingTimeInterval(-300),
                unreadCount: 2,
                otherUserName: "Zahraa Mohammad",
                otherUserAvatar: nil
            ),
            Conversation(
                id: "2",
                user1Id: "current_user",
                user2Id: "user_2",
                createdAt: Date().addingTimeInterval(-172800),
                lastMessage: "Thank you for the service!",
                lastMessageDate: Date().addingTimeInterval(-3600),
                unreadCount: 0,
                otherUserName: "Mariam Ali",
                otherUserAvatar: nil
            ),
            Conversation(
                id: "3",
                user1Id: "current_user",
                user2Id: "user_3",
                createdAt: Date().addingTimeInterval(-259200),
                lastMessage: "See you tomorrow at 3 PM",
                lastMessageDate: Date().addingTimeInterval(-7200),
                unreadCount: 1,
                otherUserName: "Hussain Adel",
                otherUserAvatar: nil
            ),
            Conversation(
                id: "4",
                user1Id: "current_user",
                user2Id: "user_4",
                createdAt: Date().addingTimeInterval(-345600),
                lastMessage: "The price is negotiable",
                lastMessageDate: Date().addingTimeInterval(-10800),
                unreadCount: 0,
                otherUserName: "Noon Hassan",
                otherUserAvatar: nil
            ),
            Conversation(
                id: "5",
                user1Id: "current_user",
                user2Id: "user_5",
                createdAt: Date().addingTimeInterval(-432000),
                lastMessage: "I'll bring the tools with me",
                lastMessageDate: Date().addingTimeInterval(-14400),
                unreadCount: 3,
                otherUserName: "Sama Ahmed",
                otherUserAvatar: nil
            ),
            Conversation(
                id: "6",
                user1Id: "current_user",
                user2Id: "user_6",
                createdAt: Date().addingTimeInterval(-518400),
                lastMessage: "Can we reschedule?",
                lastMessageDate: Date().addingTimeInterval(-18000),
                unreadCount: 0,
                otherUserName: "Fatima",
                otherUserAvatar: nil
            )
        ]
    }
    
    private func loadSampleMessages() {
        currentMessages = [
            Message(
                id: UUID(),
                conversationId: "1",
                senderId: "current_user",
                content: "Hello, I need help with plumbing",
                timestamp: Date().addingTimeInterval(-600),
                isRead: true,
                messageType: .text
            ),
            Message(
                id: UUID(),
                conversationId: "1",
                senderId: "user_1",
                content: "How can I help you?",
                timestamp: Date().addingTimeInterval(-300),
                isRead: true,
                messageType: .text
            ),
            Message(
                id: UUID(),
                conversationId: "1",
                senderId: "current_user",
                content: "My kitchen sink is blocked",
                timestamp: Date().addingTimeInterval(-240),
                isRead: true,
                messageType: .text
            ),
            Message(
                id: UUID(),
                conversationId: "1",
                senderId: "user_1",
                content: "I can come tomorrow morning",
                timestamp: Date().addingTimeInterval(-180),
                isRead: true,
                messageType: .text
            ),
            Message(
                id: UUID(),
                conversationId: "1",
                senderId: "current_user",
                content: "That would be perfect! What time?",
                timestamp: Date().addingTimeInterval(-120),
                isRead: false,
                messageType: .text
            )
        ]
    }
    
    func sendMessage() {
        guard !newMessageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        
        let newMessage = Message(
            id: UUID(),
            conversationId: "1",
            senderId: "current_user",
            content: newMessageText,
            timestamp: Date(),
            isRead: false,
            messageType: .text
        )
        
        currentMessages.append(newMessage)
        newMessageText = ""
        
        if let index = conversations.firstIndex(where: { $0.id == "1" }) {
            conversations[index] = Conversation(
                id: conversations[index].id,
                user1Id: conversations[index].user1Id,
                user2Id: conversations[index].user2Id,
                createdAt: conversations[index].createdAt,
                lastMessage: newMessage.content,
                lastMessageDate: Date(),
                unreadCount: conversations[index].unreadCount,
                otherUserName: conversations[index].otherUserName,
                otherUserAvatar: conversations[index].otherUserAvatar
            )
        }
    }
}