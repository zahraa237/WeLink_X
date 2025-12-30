import SwiftUI

struct FavoritesView: View {
    @StateObject private var viewModel = HistoryFavoritesViewModel()
    @State private var selectedSegment = 0
    
    var body: some View {
        VStack(spacing: 0) {
            // Segment Control
            Picker("Favorites", selection: $selectedSegment) {
                Text("Services").tag(0)
                Text("Providers").tag(1)
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding()
            
            // Content
            if selectedSegment == 0 {
                servicesView
            } else {
                providersView
            }
        }
    }
    
    private var servicesView: some View {
        Group {
            if viewModel.favoriteServices.isEmpty {
                emptyStateView(type: "Services")
            } else {
                List {
                    ForEach(viewModel.favoriteServices) { service in
                        ServiceRow(service: service) {
                            viewModel.toggleServiceFavorite(service)
                        }
                    }
                }
                .listStyle(InsetGroupedListStyle())
            }
        }
    }
    
    private var providersView: some View {
        Group {
            if viewModel.favoriteProviders.isEmpty {
                emptyStateView(type: "Providers")
            } else {
                List {
                    ForEach(viewModel.favoriteProviders) { provider in
                        ProviderRow(provider: provider) {
                            viewModel.toggleProviderFavorite(provider)
                        }
                    }
                }
                .listStyle(InsetGroupedListStyle())
            }
        }
    }
    
    private func emptyStateView(type: String) -> some View {
        VStack(spacing: 20) {
            Image(systemName: "heart.slash")
                .font(.system(size: 60))
                .foregroundColor(.secondary)
            
            VStack(spacing: 8) {
                Text("No Favorite \(type)")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text("Your favorite \(type.lowercased()) will appear here.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, 40)
    }
}

struct ServiceRow: View {
    let service: FavoriteService
    let onFavoriteToggle: () -> Void
    
    var body: some View {
        HStack(spacing: 16) {
            // Service Icon
            ZStack {
                Circle()
                    .fill(Color(hex: "2D493A").opacity(0.1))
                    .frame(width: 50, height: 50)
                
                Image(systemName: categoryIcon(service.category))
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(Color(hex: "2D493A"))
            }
            
            // Content
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(service.serviceName)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.primary)
                        .lineLimit(1)
                    
                    Spacer()
                    
                    Button(action: onFavoriteToggle) {
                        Image(systemName: service.isFavorite ? "heart.fill" : "heart")
                            .font(.system(size: 16))
                            .foregroundColor(service.isFavorite ? .red : .gray)
                    }
                }
                
                Text(service.providerName)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                
                HStack {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.yellow)
                        
                        Text(String(format: "%.1f", service.rating))
                            .font(.system(size: 12))
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    Text(service.category)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(Color(hex: "2D493A"))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color(hex: "2D493A").opacity(0.1))
                        .cornerRadius(8)
                }
            }
        }
        .padding(.vertical, 8)
    }
    
    private func categoryIcon(_ category: String) -> String {
        switch category.lowercased() {
        case "home repair":
            return "hammer.fill"
        case "education":
            return "book.fill"
        case "design":
            return "paintbrush.fill"
        case "cleaning":
            return "sparkles"
        default:
            return "star.fill"
        }
    }
}

struct ProviderRow: View {
    let provider: FavoriteProvider
    let onFavoriteToggle: () -> Void
    
    var body: some View {
        HStack(spacing: 16) {
            // Provider Avatar
            ZStack {
                Circle()
                    .fill(Color(hex: "2D493A").opacity(0.1))
                    .frame(width: 50, height: 50)
                
                Text(String(provider.name.prefix(1)))
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(Color(hex: "2D493A"))
            }
            
            // Content
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    HStack(spacing: 4) {
                        Text(provider.name)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.primary)
                            .lineLimit(1)
                        
                        if provider.isVerified {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: 14))
                                .foregroundColor(.blue)
                        }
                    }
                    
                    Spacer()
                    
                    Button(action: onFavoriteToggle) {
                        Image(systemName: provider.isFavorite ? "heart.fill" : "heart")
                            .font(.system(size: 16))
                            .foregroundColor(provider.isFavorite ? .red : .gray)
                    }
                }
                
                Text(provider.service)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                
                HStack {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.yellow)
                        
                        Text(String(format: "%.1f", provider.rating))
                            .font(.system(size: 12))
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    if provider.isVerified {
                        Text("Verified")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.blue)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 2)
                            .background(Color.blue.opacity(0.1))
                            .cornerRadius(8)
                    }
                }
            }
        }
        .padding(.vertical, 8)
    }
}

#if DEBUG
struct FavoritesView_Previews: PreviewProvider {
    static var previews: some View {
        FavoritesView()
    }
}
#endif