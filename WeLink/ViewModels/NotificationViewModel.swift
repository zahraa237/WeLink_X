import Foundation
import SwiftUI

class NotificationViewModel: ObservableObject {
    @Published var notifications: [WeLinkNotification] = []
    @Published var unreadCount: Int = 0
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    init() {
        loadNotifications()
    }
    
    // MARK: - Public Methods
    func loadNotifications() {
        DispatchQueue.main.async {
            self.isLoading = true
        }
        
        // Simulate network delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.loadSampleNotifications()
            self.isLoading = false
        }
    }
    
    func markAsRead(_ notification: WeLinkNotification) {
        if let index = notifications.firstIndex(where: { $0.id == notification.id }) {
            notifications[index].isRead = true
            updateUnreadCount()
        }
    }
    
    func markAllAsRead() {
        for index in notifications.indices {
            notifications[index].isRead = true
        }
        updateUnreadCount()
    }
    
    func deleteNotification(_ notification: WeLinkNotification) {
        notifications.removeAll { $0.id == notification.id }
        updateUnreadCount()
    }
    
    // MARK: - Private Methods
    private func loadSampleNotifications() {
        notifications = [
            WeLinkNotification(
                id: UUID(),
                title: "Booking Confirmed",
                message: "Your tutoring session has been confirmed for tomorrow at 3 PM",
                type: .bookingConfirmed,
                date: Date().addingTimeInterval(-3600),
                isRead: false,
                userId: nil,
                relatedId: nil
            ),
            WeLinkNotification(
                id: UUID(),
                title: "New Message",
                message: "You have a new message from your tutor",
                type: .newMessage,
                date: Date().addingTimeInterval(-7200),
                isRead: false,
                userId: nil,
                relatedId: nil
            ),
            WeLinkNotification(
                id: UUID(),
                title: "Service Request",
                message: "New tutoring request for Mathematics",
                type: .newBookingRequest,
                date: Date().addingTimeInterval(-10800),
                isRead: true,
                userId: nil,
                relatedId: nil
            ),
            WeLinkNotification(
                id: UUID(),
                title: "Review Reminder",
                message: "Please leave a review for your completed session",
                type: .reviewReminder,
                date: Date().addingTimeInterval(-18000),
                isRead: true,
                userId: nil,
                relatedId: nil
            ),
            WeLinkNotification(
                id: UUID(),
                title: "Booking Rejected",
                message: "Your booking request has been declined",
                type: .bookingRejected,
                date: Date().addingTimeInterval(-21600),
                isRead: true,
                userId: nil,
                relatedId: nil
            ),
            WeLinkNotification(
                id: UUID(),
                title: "New Review",
                message: "You received a 5-star review!",
                type: .newReview,
                date: Date().addingTimeInterval(-25200),
                isRead: true,
                userId: nil,
                relatedId: nil
            )
        ]
        updateUnreadCount()
    }
    
    private func updateUnreadCount() {
        unreadCount = notifications.filter { !$0.isRead }.count
    }
}