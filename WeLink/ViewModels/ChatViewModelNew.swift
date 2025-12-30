import Foundation
import SwiftUI
import Supabase

class ChatViewModel: ObservableObject {
    @Published var messages: [Message] = []
    @Published var conversations: [Conversation] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var currentUserId: String?
    
    private let client = SupabaseClientManager.shared.client
    
    init() {
        getCurrentUser()
        loadConversations()
    }
    
    // MARK: - User Management
    private func getCurrentUser() {
        Task {
            do {
                let session = try await client.auth.session
                await MainActor.run {
                    self.currentUserId = session.user.id.uuidString
                }
            } catch {
                print("No active session: \(error.localizedDescription)")
                // Use sample data for demo
                await MainActor.run {
                    self.currentUserId = "sample_user_id"
                    self.loadSampleData()
                }
            }
        }
    }
    
    // MARK: - Conversations
    func loadConversations() {
        Task {
            await fetchConversations()
        }
    }
    
    @MainActor
    private func fetchConversations() async {
        isLoading = true
        errorMessage = nil
        
        guard let currentUserId = currentUserId else {
            loadSampleData()
            isLoading = false
            return
        }
        
        do {
            // Fetch conversations where current user is involved
            let conversationRows: [ConversationRow] = try await client.database
                .from("conversations")
                .select("*")
                .or("user1_id.eq.\(currentUserId),user2_id.eq.\(currentUserId)")
                .order("created_at", ascending: false)
                .execute()
                .value
            
            var fetchedConversations: [Conversation] = []
            
            for row in conversationRows {
                // Determine other user ID
                let otherUserId = row.user1_id == currentUserId ? row.user2_id : row.user1_id
                
                // Fetch other user info
                let users: [UserRow] = try await client.database
                    .from("users")
                    .select("id, name, image, email")
                    .eq("id", value: otherUserId)
                    .limit(1)
                    .execute()
                    .value
                
                let otherUser = users.first
                
                // Fetch last message
                let messages: [MessageRow] = try await client.database
                    .from("messages")
                    .select("*")
                    .eq("conversation_id", value: row.id)
                    .order("created_at", ascending: false)
                    .limit(1)
                    .execute()
                    .value
                
                let lastMessage = messages.first
                
                // Count unread messages
                let unreadMessages: [MessageRow] = try await client.database
                    .from("messages")
                    .select("id")
                    .eq("conversation_id", value: row.id)
                    .eq("is_read", value: false)
                    .neq("sender_id", value: currentUserId)
                    .execute()
                    .value
                
                var conversation = Conversation(
                    id: row.id,
                    user1Id: row.user1_id,
                    user2Id: row.user2_id,
                    createdAt: parseDate(row.created_at) ?? Date(),
                    lastMessage: lastMessage?.content,
                    lastMessageTime: lastMessage?.created_at.flatMap(parseDate),
                    unreadCount: unreadMessages.count
                )
                
                conversation.otherUserName = otherUser?.name ?? "Unknown User"
                conversation.otherUserAvatar = otherUser?.image
                
                fetchedConversations.append(conversation)
            }
            
            conversations = fetchedConversations
            
        } catch {
            errorMessage = "Failed to load conversations: \(error.localizedDescription)"
            loadSampleData()
        }
        
        isLoading = false
    }
    
    // MARK: - Messages
    func loadMessages(for conversationId: String) {
        Task {
            await fetchMessages(conversationId: conversationId)
        }
    }
    
    @MainActor
    private func fetchMessages(conversationId: String) async {
        isLoading = true
        
        do {
            let messageRows: [MessageRow] = try await client.database
                .from("messages")
                .select("*")
                .eq("conversation_id", value: conversationId)
                .order("created_at", ascending: true)
                .execute()
                .value
            
            let fetchedMessages = messageRows.compactMap { row -> Message? in
                guard let id = UUID(uuidString: row.id),
                      let timestamp = parseDate(row.created_at) else {
                    return nil
                }
                
                let messageType = Message.MessageType(rawValue: row.message_type ?? "text") ?? .text
                
                return Message(
                    id: id,
                    conversationId: row.conversation_id,
                    senderId: row.sender_id,
                    content: row.content,
                    timestamp: timestamp,
                    isRead: row.is_read,
                    messageType: messageType
                )
            }
            
            messages = fetchedMessages
            
            // Mark messages as read
            await markMessagesAsRead(conversationId: conversationId)
            
        } catch {
            errorMessage = "Failed to load messages: \(error.localizedDescription)"
            loadSampleMessages()
        }
        
        isLoading = false
    }
    
    func sendMessage(_ content: String, to conversationId: String) {
        Task {
            await sendMessageToDatabase(content: content, conversationId: conversationId)
        }
    }
    
    @MainActor
    private func sendMessageToDatabase(content: String, conversationId: String) async {
        guard let currentUserId = currentUserId else { return }
        
        do {
            let messageId = UUID().uuidString
            
            _ = try await client.database
                .from("messages")
                .insert([
                    "id": messageId,
                    "conversation_id": conversationId,
                    "sender_id": currentUserId,
                    "content": content,
                    "is_read": false,
                    "message_type": "text"
                ])
                .execute()
            
            // Reload messages
            await fetchMessages(conversationId: conversationId)
            
        } catch {
            errorMessage = "Failed to send message: \(error.localizedDescription)"
        }
    }
    
    private func markMessagesAsRead(conversationId: String) async {
        guard let currentUserId = currentUserId else { return }
        
        do {
            _ = try await client.database
                .from("messages")
                .update(["is_read": true])
                .eq("conversation_id", value: conversationId)
                .neq("sender_id", value: currentUserId)
                .execute()
        } catch {
            print("Failed to mark messages as read: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Sample Data
    private func loadSampleData() {
        conversations = [
            Conversation(
                id: "1",
                user1Id: "current_user",
                user2Id: "tutor_1",
                createdAt: Date().addingTimeInterval(-86400),
                lastMessage: "Thanks for the great tutoring session!",
                lastMessageTime: Date().addingTimeInterval(-3600),
                unreadCount: 0
            ),
            Conversation(
                id: "2",
                user1Id: "current_user",
                user2Id: "tutor_2",
                createdAt: Date().addingTimeInterval(-172800),
                lastMessage: "When can we schedule the next session?",
                lastMessageTime: Date().addingTimeInterval(-7200),
                unreadCount: 2
            )
        ]
        
        // Set sample user names
        conversations[0].otherUserName = "Ahmed Al-Rashid"
        conversations[1].otherUserName = "Sara Mohammed"
    }
    
    private func loadSampleMessages() {
        messages = [
            Message(
                id: UUID(),
                conversationId: "1",
                senderId: "tutor_1",
                content: "Hi! Ready for today's math session?",
                timestamp: Date().addingTimeInterval(-3600),
                isRead: true,
                messageType: .text
            ),
            Message(
                id: UUID(),
                conversationId: "1",
                senderId: "current_user",
                content: "Yes, I'm ready! Let's start with algebra.",
                timestamp: Date().addingTimeInterval(-3500),
                isRead: true,
                messageType: .text
            )
        ]
    }
    
    // MARK: - Utilities
    private func parseDate(_ dateString: String) -> Date? {
        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        
        var date = isoFormatter.date(from: dateString)
        if date == nil {
            isoFormatter.formatOptions = [.withInternetDateTime]
            date = isoFormatter.date(from: dateString)
        }
        
        return date
    }
    
    func isMessageFromCurrentUser(_ message: Message) -> Bool {
        return message.senderId == currentUserId
    }
}