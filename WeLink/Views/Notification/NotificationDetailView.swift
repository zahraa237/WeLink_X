import SwiftUI

struct NotificationDetailView: View {
    let notification: WeLinkNotification
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Header Section
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            // Icon
                            ZStack {
                                Circle()
                                    .fill(Color(hex: notification.type.color).opacity(0.1))
                                    .frame(width: 60, height: 60)
                                
                                Image(systemName: notification.type.iconName)
                                    .font(.system(size: 24, weight: .medium))
                                    .foregroundColor(Color(hex: notification.type.color))
                            }
                            
                            Spacer()
                            
                            // Time
                            Text(formatRelativeTime(notification.date))
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        
                        // Title
                        Text(notification.title)
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        // Category Badge
                        HStack {
                            Text(notification.type.rawValue.replacingOccurrences(of: "_", with: " ").capitalized)
                                .font(.caption)
                                .fontWeight(.medium)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color(hex: notification.type.color).opacity(0.1))
                                .foregroundColor(Color(hex: notification.type.color))
                                .cornerRadius(8)
                            
                            Spacer()
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                    
                    // Message Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Message")
                            .font(.headline)
                        
                        Text(notification.message)
                            .font(.body)
                            .foregroundColor(.primary)
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                    
                    // Actions Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Actions")
                            .font(.headline)
                        
                        VStack(spacing: 12) {
                            Button(action: {
                                // Handle primary action
                            }) {
                                HStack {
                                    Text("View Details")
                                        .fontWeight(.semibold)
                                    Spacer()
                                    Image(systemName: "arrow.right")
                                }
                                .foregroundColor(.white)
                                .padding()
                                .background(Color(hex: "2D493A"))
                                .cornerRadius(10)
                            }
                            
                            Button(action: {
                                // Handle secondary action
                            }) {
                                HStack {
                                    Text("Contact Support")
                                        .fontWeight(.medium)
                                    Spacer()
                                    Image(systemName: "message")
                                }
                                .foregroundColor(Color(hex: "2D493A"))
                                .padding()
                                .background(Color(.systemBackground))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color(hex: "2D493A"), lineWidth: 1)
                                )
                            }
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                    
                    Spacer()
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Notification")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                leading: Button("Close") {
                    presentationMode.wrappedValue.dismiss()
                },
                trailing: Button(action: {
                    // Share action
                }) {
                    Image(systemName: "square.and.arrow.up")
                }
            )
        }
    }
    
    private func formatRelativeTime(_ date: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: date, relativeTo: Date())
    }
}

#if DEBUG
struct NotificationDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NotificationDetailView(
            notification: WeLinkNotification(
                id: UUID(),
                title: "Booking Confirmed",
                message: "Your tutoring session has been confirmed for tomorrow at 3 PM. Please be ready 5 minutes before the scheduled time.",
                type: .bookingConfirmed,
                date: Date().addingTimeInterval(-3600),
                isRead: false,
                userId: nil,
                relatedId: nil
            )
        )
    }
}
#endif