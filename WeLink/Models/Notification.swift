import Foundation

struct WeLinkNotification: Identifiable, Codable {
    let id: UUID
    let title: String
    let message: String
    let type: NotificationType
    let date: Date
    var isRead: Bool
    let userId: String?
    let relatedId: String?
    
    enum NotificationType: String, Codable, CaseIterable {
        case bookingConfirmed = "booking_confirmed"
        case bookingRejected = "booking_rejected"
        case newBookingRequest = "new_booking"
        case newMessage = "new_message"
        case reviewReminder = "review_reminder"
        case newReview = "new_review"
        case providerApplication = "provider_application"
        case systemUpdate = "system_update"
        
        var iconName: String {
            switch self {
            case .bookingConfirmed:
                return "checkmark.circle.fill"
            case .bookingRejected:
                return "xmark.circle.fill"
            case .newBookingRequest:
                return "calendar.badge.plus"
            case .newMessage:
                return "message.fill"
            case .reviewReminder:
                return "star.circle"
            case .newReview:
                return "star.fill"
            case .providerApplication:
                return "person.badge.plus"
            case .systemUpdate:
                return "gear.circle.fill"
            }
        }
        
        var color: String {
            switch self {
            case .bookingConfirmed, .newReview:
                return "2D493A" // WeLink green
            case .bookingRejected:
                return "FF3B30" // Red
            case .newBookingRequest, .providerApplication:
                return "007AFF" // Blue
            case .newMessage:
                return "34C759" // Green
            case .reviewReminder:
                return "FF9500" // Orange
            case .systemUpdate:
                return "8E8E93" // Gray
            }
        }
    }
}