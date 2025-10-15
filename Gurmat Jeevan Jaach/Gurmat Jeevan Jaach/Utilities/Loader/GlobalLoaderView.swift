import SwiftUI

struct GlobalLoaderView: View {
    var body: some View {
        ZStack {
            // Dimmed blurred background
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .blur(radius: 2)

            VStack(spacing: 12) {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    .scaleEffect(1.5)

                Text("Please wait...")
                    .foregroundColor(.white)
                    .font(.system(size: 16, weight: .medium))
            }
            .padding(20)
            .background(Color.black.opacity(0.6))
            .cornerRadius(16)
            .shadow(radius: 10)
        }
    }
}
