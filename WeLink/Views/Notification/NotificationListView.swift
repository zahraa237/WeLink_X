import SwiftUI

struct NotificationListView: View {
    @StateObject private var viewModel = NotificationViewModel()
    @State private var selectedNotification: WeLinkNotification?
    @State private var showingDeleteAlert = false
    @State private var notificationToDelete: WeLinkNotification?
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Custom Header
                    headerView
                    
                    if viewModel.isLoading {
                        loadingView
                    } else if viewModel.notifications.isEmpty {
                        emptyStateView
                    } else {
                        notificationsList
                    }
                }
            }
            .navigationBarHidden(true)
            .sheet(item: $selectedNotification) { notification in
                NotificationDetailView(notification: notification)
            }
            .alert("Delete Notification", isPresented: $showingDeleteAlert) {
                Button("Delete", role: .destructive) {
                    if let notification = notificationToDelete {
                        viewModel.deleteNotification(notification)
                    }
                }
                Button("Cancel", role: .cancel) { }
            } message: {
                Text("Are you sure you want to delete this notification?")
            }
            .onAppear {
                viewModel.loadNotifications()
            }
        }
    }
    
    // MARK: - Header View
    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Notifications")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                
                if viewModel.unreadCount > 0 {
                    Text("\(viewModel.unreadCount) unread")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            if !viewModel.notifications.isEmpty {
                Button(action: {
                    viewModel.markAllAsRead()
                }) {
                    Text("Mark All Read")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(Color(hex: "2D493A"))
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(Color(.systemBackground))
    }
    
    // MARK: - Loading View
    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.2)
            Text("Loading notifications...")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - Empty State View
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "bell.slash")
                .font(.system(size: 60))
                .foregroundColor(.secondary)
            
            VStack(spacing: 8) {
                Text("No Notifications")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text("You're all caught up! New notifications will appear here.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, 40)
    }
    
    // MARK: - Notifications List
    private var notificationsList: some View {
        List {
            // Unread Notifications
            let unreadNotifications = viewModel.notifications.filter { !$0.isRead }
            if !unreadNotifications.isEmpty {
                Section("New") {
                    ForEach(unreadNotifications) { notification in
                        NotificationRow(notification: notification)
                            .onTapGesture {
                                selectedNotification = notification
                                viewModel.markAsRead(notification)
                            }
                            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                Button("Delete") {
                                    notificationToDelete = notification
                                    showingDeleteAlert = true
                                }
                                .tint(.red)
                                
                                Button("Mark Read") {
                                    viewModel.markAsRead(notification)
                                }
                                .tint(Color(hex: "2D493A"))
                            }
                    }
                }
            }
            
            // Read Notifications
            let readNotifications = viewModel.notifications.filter { $0.isRead }
            if !readNotifications.isEmpty {
                Section("Earlier") {
                    ForEach(readNotifications) { notification in
                        NotificationRow(notification: notification)
                            .onTapGesture {
                                selectedNotification = notification
                            }
                            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                Button("Delete") {
                                    notificationToDelete = notification
                                    showingDeleteAlert = true
                                }
                                .tint(.red)
                            }
                    }
                }
            }
        }
        .listStyle(InsetGroupedListStyle())
    }
}

// MARK: - Notification Row
struct NotificationRow: View {
    let notification: WeLinkNotification
    
    var body: some View {
        HStack(spacing: 16) {
            // Notification Icon
            ZStack {
                Circle()
                    .fill(Color(hex: notification.type.color).opacity(0.1))
                    .frame(width: 44, height: 44)
                
                Image(systemName: notification.type.iconName)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(Color(hex: notification.type.color))
            }
            
            // Content
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(notification.title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.primary)
                        .lineLimit(1)
                    
                    Spacer()
                    
                    Text(formatRelativeTime(notification.date))
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.secondary)
                }
                
                Text(notification.message)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
            }
            
            // Unread Indicator
            if !notification.isRead {
                Circle()
                    .fill(Color(hex: "2D493A"))
                    .frame(width: 8, height: 8)
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 4)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(notification.isRead ? Color.clear : Color(hex: "2D493A").opacity(0.03))
        )
    }
    
    private func formatRelativeTime(_ date: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: date, relativeTo: Date())
    }
}

// MARK: - Preview
#if DEBUG
struct NotificationListView_Previews: PreviewProvider {
    static var previews: some View {
        NotificationListView()
    }
}
#endif