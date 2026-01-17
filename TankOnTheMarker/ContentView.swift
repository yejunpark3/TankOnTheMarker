import SwiftUI

struct ContentView: View {
    @Environment(\.openImmersiveSpace) private var openImmersiveSpace
    @Environment(\.dismissImmersiveSpace) private var dismissImmersiveSpace
    @Environment(ImageTrackingManager.self) private var imageTrackingManager

    @State private var isImmersiveSpaceOpened = false

    var body: some View {
        ZStack {
            // Background to ensure visibility
            Color.black.opacity(0.3)
                .ignoresSafeArea()

            VStack(spacing: 30) {
                // Header with emoji
                VStack(spacing: 10) {
                    Text("🎮")
                        .font(.system(size: 60))

                    Text("Tank On The Marker")
                        .font(.extraLargeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text("Vision Marker Tracking Demo")
                        .font(.title3)
                        .foregroundColor(.white.opacity(0.8))
                }
                .padding(.top, 40)

                Spacer()

                // Status display
                if isImmersiveSpaceOpened {
                    StatusView(status: imageTrackingManager.trackingStatus)
                        .padding(.bottom, 20)
                } else {
                    Text("Press button to start")
                        .font(.title2)
                        .foregroundColor(.white.opacity(0.6))
                        .padding(.bottom, 20)
                }

                // Main button
                Button {
                    Task {
                        if isImmersiveSpaceOpened {
                            print("🛑 Closing immersive space...")
                            await dismissImmersiveSpace()
                            isImmersiveSpaceOpened = false
                            print("✅ Immersive space closed")
                        } else {
                            print("🚀 Opening immersive space...")
                            let result = await openImmersiveSpace(id: "ImmersiveSpace")
                            print("📊 Result: \(result)")
                            if case .opened = result {
                                isImmersiveSpaceOpened = true
                                print("✅ Immersive space opened successfully")
                            } else {
                                print("❌ Failed to open immersive space: \(result)")
                            }
                        }
                    }
                } label: {
                    HStack(spacing: 15) {
                        Image(systemName: isImmersiveSpaceOpened ? "xmark.circle.fill" : "play.circle.fill")
                            .font(.title)
                        Text(isImmersiveSpaceOpened ? "Exit MR Experience" : "Start Tank Tracking")
                            .font(.title2)
                            .fontWeight(.semibold)
                    }
                    .padding(.horizontal, 40)
                    .padding(.vertical, 20)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.extraLarge)
                .tint(isImmersiveSpaceOpened ? .red : .blue)

                Spacer()

                // Info text
                Text("👀 Look for a green sphere in front of you")
                    .font(.footnote)
                    .foregroundColor(.white.opacity(0.5))
                    .padding(.bottom, 20)
            }
            .padding(40)
        }
        .onAppear {
            print("✅ ContentView appeared")
        }
    }
}

struct StatusView: View {
    let status: ImageTrackingManager.TrackingStatus

    var body: some View {
        VStack(spacing: 15) {
            HStack(spacing: 12) {
                Circle()
                    .fill(statusColor)
                    .frame(width: 20, height: 20)
                    .shadow(color: statusColor.opacity(0.5), radius: 10)

                Text(statusText)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
            }

            if case .error(let message) = status {
                Text(message)
                    .font(.caption)
                    .foregroundColor(.red.opacity(0.8))
                    .multilineTextAlignment(.center)
            }
        }
        .padding(20)
        .background(.ultraThickMaterial)
        .cornerRadius(15)
        .shadow(radius: 10)
    }

    private var statusColor: Color {
        switch status {
        case .notStarted:
            return .gray
        case .searching:
            return .yellow
        case .found:
            return .green
        case .anchored:
            return .blue
        case .error:
            return .red
        }
    }

    private var statusText: String {
        switch status {
        case .notStarted:
            return "⏸️ Not Started"
        case .searching:
            return "🔍 Searching for marker..."
        case .found:
            return "✅ Marker Found!"
        case .anchored:
            return "⚓ Tank Anchored"
        case .error:
            return "❌ Error"
        }
    }
}

#Preview {
    ContentView()
}
