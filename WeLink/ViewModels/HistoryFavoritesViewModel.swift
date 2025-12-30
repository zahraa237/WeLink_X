import Foundation
import SwiftUI

class HistoryFavoritesViewModel: ObservableObject {
    @Published var bookings: [Booking] = []
    @Published var favoriteServices: [FavoriteService] = []
    @Published var favoriteProviders: [FavoriteProvider] = []
    @Published var selectedTab: HistoryFavoritesTab = .history
    
    init() {
        loadSampleData()
    }
    
    private func loadSampleData() {
        bookings = [
            Booking(
                id: UUID(),
                serviceName: "Plumbing & Pipe Repair",
                providerName: "Mohammed Hassan",
                date: Date().addingTimeInterval(-86400),
                status: .completed,
                amount: 45.0
            ),
            Booking(
                id: UUID(),
                serviceName: "Tutoring - Math",
                providerName: "Ali Ahmed",
                date: Date().addingTimeInterval(-172800),
                status: .completed,
                amount: 30.0
            ),
            Booking(
                id: UUID(),
                serviceName: "Home Cleaning",
                providerName: "Fatima Mohammed",
                date: Date().addingTimeInterval(-259200),
                status: .cancelled,
                amount: 25.0
            ),
            Booking(
                id: UUID(),
                serviceName: "Car Repair",
                providerName: "Hassan Ali",
                date: Date().addingTimeInterval(-345600),
                status: .completed,
                amount: 120.0
            )
        ]
        
        favoriteServices = [
            FavoriteService(
                id: UUID(),
                serviceName: "Plumbing & Pipe Repair",
                providerName: "Mohammed Hassan",
                category: "Home Repair",
                rating: 4.8,
                isFavorite: true
            ),
            FavoriteService(
                id: UUID(),
                serviceName: "Tutoring - Math",
                providerName: "Ali Ahmed",
                category: "Education",
                rating: 4.9,
                isFavorite: true
            ),
            FavoriteService(
                id: UUID(),
                serviceName: "Graphic Design",
                providerName: "Sara Mohammed",
                category: "Design",
                rating: 4.7,
                isFavorite: true
            )
        ]
        
        favoriteProviders = [
            FavoriteProvider(
                id: UUID(),
                name: "Mohammed Hassan",
                service: "Plumbing & Pipe Repair",
                rating: 4.8,
                isVerified: true,
                isFavorite: true
            ),
            FavoriteProvider(
                id: UUID(),
                name: "Ali Ahmed",
                service: "Tutoring",
                rating: 4.9,
                isVerified: true,
                isFavorite: true
            ),
            FavoriteProvider(
                id: UUID(),
                name: "Fatima Mohammed",
                service: "Home Cleaning",
                rating: 4.5,
                isVerified: false,
                isFavorite: true
            )
        ]
    }
    
    func toggleServiceFavorite(_ service: FavoriteService) {
        if let index = favoriteServices.firstIndex(where: { $0.id == service.id }) {
            favoriteServices[index].isFavorite.toggle()
        }
    }
    
    func toggleProviderFavorite(_ provider: FavoriteProvider) {
        if let index = favoriteProviders.firstIndex(where: { $0.id == provider.id }) {
            favoriteProviders[index].isFavorite.toggle()
        }
    }
}

enum HistoryFavoritesTab {
    case history
    case favorites
}