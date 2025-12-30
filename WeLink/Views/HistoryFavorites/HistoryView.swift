import SwiftUI

struct HistoryView: View {
    @StateObject private var viewModel = HistoryFavoritesViewModel()
    @State private var selectedBooking: Booking?
    
    var body: some View {
        VStack {
            if viewModel.bookings.isEmpty {
                emptyStateView
            } else {
                List {
                    ForEach(viewModel.bookings) { booking in
                        BookingRow(booking: booking)
                            .onTapGesture {
                                selectedBooking = booking
                            }
                    }
                }
                .listStyle(InsetGroupedListStyle())
            }
        }
        .sheet(item: $selectedBooking) { booking in
            BookingDetailView(booking: booking)
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "clock.arrow.circlepath")
                .font(.system(size: 60))
                .foregroundColor(.secondary)
            
            VStack(spacing: 8) {
                Text("No Service History")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text("Your completed and past services will appear here.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, 40)
    }
}

struct BookingRow: View {
    let booking: Booking
    
    var body: some View {
        HStack(spacing: 16) {
            // Service Icon
            ZStack {
                Circle()
                    .fill(statusColor.opacity(0.1))
                    .frame(width: 50, height: 50)
                
                Image(systemName: statusIcon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(statusColor)
            }
            
            // Content
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(booking.serviceName)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.primary)
                        .lineLimit(1)
                    
                    Spacer()
                    
                    if let amount = booking.amount {
                        Text("$\(Int(amount))")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(Color(hex: "2D493A"))
                    }
                }
                
                Text(booking.providerName)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                
                HStack {
                    Text(formatDate(booking.date))
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Text(booking.status.rawValue)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(statusColor)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(statusColor.opacity(0.1))
                        .cornerRadius(8)
                }
            }
        }
        .padding(.vertical, 8)
    }
    
    private var statusColor: Color {
        switch booking.status {
        case .completed:
            return .green
        case .confirmed:
            return Color(hex: "2D493A")
        case .pending:
            return .orange
        case .cancelled:
            return .red
        }
    }
    
    private var statusIcon: String {
        switch booking.status {
        case .completed:
            return "checkmark.circle.fill"
        case .confirmed:
            return "calendar.circle.fill"
        case .pending:
            return "clock.circle.fill"
        case .cancelled:
            return "xmark.circle.fill"
        }
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}

struct BookingDetailView: View {
    let booking: Booking
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Header
                    VStack(alignment: .leading, spacing: 12) {
                        Text(booking.serviceName)
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text("by \(booking.providerName)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        HStack {
                            Text(booking.status.rawValue)
                                .font(.caption)
                                .fontWeight(.medium)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(statusColor.opacity(0.1))
                                .foregroundColor(statusColor)
                                .cornerRadius(8)
                            
                            Spacer()
                            
                            if let amount = booking.amount {
                                Text("$\(Int(amount))")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundColor(Color(hex: "2D493A"))
                            }
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                    
                    // Details
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Booking Details")
                            .font(.headline)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            DetailRow(title: "Date", value: formatDate(booking.date))
                            DetailRow(title: "Status", value: booking.status.rawValue)
                            if let amount = booking.amount {
                                DetailRow(title: "Amount", value: "$\(Int(amount))")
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
            .navigationTitle("Booking Details")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                trailing: Button("Done") {
                    presentationMode.wrappedValue.dismiss()
                }
            )
        }
    }
    
    private var statusColor: Color {
        switch booking.status {
        case .completed:
            return .green
        case .confirmed:
            return Color(hex: "2D493A")
        case .pending:
            return .orange
        case .cancelled:
            return .red
        }
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

struct DetailRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            Spacer()
            
            Text(value)
                .font(.subheadline)
                .fontWeight(.medium)
        }
    }
}

#if DEBUG
struct HistoryView_Previews: PreviewProvider {
    static var previews: some View {
        HistoryView()
    }
}
#endif