import Foundation

struct Booking: Identifiable, Codable {
    let id: UUID
    let serviceName: String
    let providerName: String
    let date: Date
    let status: BookingStatus
    let amount: Double?
    
    enum BookingStatus: String, Codable {
        case pending = "Pending"
        case confirmed = "Confirmed"
        case completed = "Completed"
        case cancelled = "Cancelled"
    }
}

struct FavoriteService: Identifiable, Codable {
    let id: UUID
    let serviceName: String
    let providerName: String
    let category: String
    let rating: Double
    var isFavorite: Bool
}

struct FavoriteProvider: Identifiable, Codable {
    let id: UUID
    let name: String
    let service: String
    let rating: Double
    let isVerified: Bool
    var isFavorite: Bool
}