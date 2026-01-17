import Foundation
import ARKit
import RealityKit

@Observable
class ImageTrackingManager {
    enum TrackingStatus {
        case notStarted
        case searching
        case found
        case anchored
        case error(String)
    }

    var trackingStatus: TrackingStatus = .notStarted

    private var arkitSession = ARKitSession()
    private var imageTrackingProvider: ImageTrackingProvider?
    private var worldTrackingProvider: WorldTrackingProvider?

    func startTracking(worldAnchorManager: WorldAnchorManager) async {
        // Request authorization - only worldSensing is needed for visionOS
        let authResult = await arkitSession.requestAuthorization(for: [.worldSensing])

        guard authResult[.worldSensing] == .allowed else {
            await MainActor.run {
                trackingStatus = .error("ARKit authorization denied. Please enable World Sensing in Settings.")
            }
            return
        }

        print("✅ ARKit authorization granted")

        // Load reference images - returns array directly, not optional
        let referenceImages = ReferenceImage.loadReferenceImages(inGroupNamed: "AR Resources")

        guard !referenceImages.isEmpty else {
            await MainActor.run {
                trackingStatus = .error("Failed to load marker image from AR Resources group")
            }
            return
        }

        print("✅ Loaded \(referenceImages.count) reference images")

        // Initialize providers
        let imageProvider = ImageTrackingProvider(referenceImages: referenceImages)
        let worldProvider = WorldTrackingProvider()

        self.imageTrackingProvider = imageProvider
        self.worldTrackingProvider = worldProvider

        do {
            // Start both image tracking and world tracking
            try await arkitSession.run([imageProvider, worldProvider])

            await MainActor.run {
                trackingStatus = .searching
            }

            print("🔍 ARKit session started - SEARCHING FOR MARKER...")
            print("📸 Point your Vision Pro at the marker image!")

            // Monitor for FIRST image anchor detection
            for await update in imageProvider.anchorUpdates {
                print("📡 Anchor update received: event=\(update.event)")

                if update.event == .added {
                    let transform = update.anchor.originFromAnchorTransform
                    let position = transform.columns.3

                    print("🎯 MARKER DETECTED!")
                    print("📍 Marker position: x=\(position.x), y=\(position.y), z=\(position.z)")
                    print("📏 Height from floor: \(position.y)m (\(Int(position.y * 100))cm)")
                    print("📏 Distance from you: \(abs(position.z))m (\(Int(abs(position.z) * 100))cm)")

                    // Calculate where the red box will appear
                    let boxHeight = position.y + 0.5 // 50cm above marker
                    print("🟥 RED BOX will appear at height: \(boxHeight)m (\(Int(boxHeight * 100))cm)")
                    if boxHeight < 0.8 {
                        print("⚠️ Box will be LOW - look DOWN to see it!")
                    } else if boxHeight > 1.8 {
                        print("⚠️ Box will be HIGH - look UP to see it!")
                    } else {
                        print("✅ Box should be at comfortable viewing height")
                    }

                    await MainActor.run {
                        trackingStatus = .found
                    }

                    // Create WorldAnchor at marker position
                    print("⚓ Creating WorldAnchor at marker position...")
                    await worldAnchorManager.createWorldAnchor(
                        at: transform,
                        provider: worldProvider
                    )

                    // Stop image tracking by re-running session with only WorldTrackingProvider
                    print("🛑 Stopping image tracking...")
                    try await arkitSession.run([worldProvider])

                    await MainActor.run {
                        trackingStatus = .anchored
                    }

                    print("✅ HUGE RED BOX (50cm) should now appear 50cm above marker!")
                    print("🎉 Image tracking stopped. Object anchored to world position.")

                    // Exit the loop - we only need the first detection
                    break
                }
            }

            print("⏸️ Exited anchor monitoring loop")
        } catch {
            await MainActor.run {
                trackingStatus = .error("ARKit session error: \(error.localizedDescription)")
            }
            print("ARKit error: \(error)")
        }
    }
}
