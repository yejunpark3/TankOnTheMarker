import SwiftUI

@main
struct TankOnTheMarkerApp: App {
    @State private var imageTrackingManager = ImageTrackingManager()
    @State private var worldAnchorManager = WorldAnchorManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(imageTrackingManager)
                .environment(worldAnchorManager)
        }

        ImmersiveSpace(id: "ImmersiveSpace") {
            ImmersiveView()
                .environment(imageTrackingManager)
                .environment(worldAnchorManager)
        }
        .immersionStyle(selection: .constant(.mixed), in: .mixed)
    }
}
