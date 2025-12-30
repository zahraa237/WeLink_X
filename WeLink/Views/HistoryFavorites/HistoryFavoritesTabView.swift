import SwiftUI

struct HistoryFavoritesTabView: View {
    @StateObject private var viewModel = HistoryFavoritesViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Custom Header
                VStack(spacing: 0) {
                    Text("History & Favorites")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.top)
                    
                    HStack {
                        TabButton(
                            title: "History",
                            isSelected: viewModel.selectedTab == .history
                        ) {
                            withAnimation {
                                viewModel.selectedTab = .history
                            }
                        }
                        
                        TabButton(
                            title: "Favorites",
                            isSelected: viewModel.selectedTab == .favorites
                        ) {
                            withAnimation {
                                viewModel.selectedTab = .favorites
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom)
                }
                .background(Color(.systemBackground))
                
                TabView(selection: $viewModel.selectedTab) {
                    HistoryView()
                        .tag(HistoryFavoritesTab.history)
                    
                    FavoritesView()
                        .tag(HistoryFavoritesTab.favorites)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            }
            .navigationBarHidden(true)
        }
    }
}

struct TabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(isSelected ? Color(hex: "2D493A") : .gray)
                
                Rectangle()
                    .fill(isSelected ? Color(hex: "2D493A") : Color.clear)
                    .frame(height: 2)
                    .cornerRadius(1)
            }
        }
        .frame(maxWidth: .infinity)
    }
}

#if DEBUG
struct HistoryFavoritesTabView_Previews: PreviewProvider {
    static var previews: some View {
        HistoryFavoritesTabView()
    }
}
#endif