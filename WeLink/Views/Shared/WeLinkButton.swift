import SwiftUI

struct WeLinkButton: View {
    let title: String
    let action: () -> Void
    var backgroundColor: Color = .blue
    var textColor: Color = .white
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .padding()
                .background(backgroundColor)
                .foregroundColor(textColor)
                .cornerRadius(10)
        }
    }
}