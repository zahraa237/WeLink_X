import Foundation

struct Message: Identifiable, Codable {
    let id: UUID
    let conversationId: String
    let senderId: String
    let content: String
    let timestamp: Date
    let isRead: Bool
    let messageType: MessageType
    
    enum MessageType: String, Codable {
        case text = "text"
        case image = "image"
        case file = "file"
        case system = "system"
    }
    
    var isFromCurrentUser: Bool {
        // This will be determined by comparing with current user session
        return senderId == "current_user" // Simplified for demo
    }
}

struct Conversation: Identifiable, Codable {
    let id: String
    let user1Id: String
    let user2Id: String
    let createdAt: Date
    let lastMessage: String
    let lastMessageDate: Date
    let unreadCount: Int
    let otherUserName: String
    let otherUserAvatar: String?
    
    // Computed properties for the other user
    var otherUserId: String {
        // Will be determined based on current user
        return user1Id == "current_user" ? user2Id : user1Id
    }
}