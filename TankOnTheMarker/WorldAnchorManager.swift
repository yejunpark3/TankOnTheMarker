import Foundation
import ARKit
import RealityKit

@Observable
class WorldAnchorManager {
    var worldAnchorTransform: simd_float4x4?

    private var worldAnchorID: UUID?

    func createWorldAnchor(at transform: simd_float4x4, provider: WorldTrackingProvider) async {
        let anchor = WorldAnchor(originFromAnchorTransform: transform)

        do {
            // Use addAnchor(_:) method (correct API for WorldTrackingProvider)
            print("⚓ Adding WorldAnchor to provider...")
            try await provider.addAnchor(anchor)
            worldAnchorID = anchor.id

            let position = transform.columns.3
            print("✅ WorldAnchor created successfully!")
            print("📍 Position: x=\(position.x), y=\(position.y), z=\(position.z)")

            await MainActor.run {
                worldAnchorTransform = transform
            }

            print("🟥 RED BOX should now be visible at marker location!")

            // Monitor anchor updates for drift correction
            Task {
                for await update in provider.anchorUpdates {
                    guard update.anchor.id == worldAnchorID else { continue }

                    if update.event == .updated {
                        let updatedTransform = update.anchor.originFromAnchorTransform
                        let updatedPosition = updatedTransform.columns.3

                        print("🔄 WorldAnchor updated - drift correction")
                        print("📍 New position: x=\(updatedPosition.x), y=\(updatedPosition.y), z=\(updatedPosition.z)")

                        await MainActor.run {
                            worldAnchorTransform = updatedTransform
                        }
                    } else if update.event == .removed {
                        print("❌ WorldAnchor removed")

                        await MainActor.run {
                            worldAnchorTransform = nil
                            worldAnchorID = nil
                        }
                    }
                }
            }
        } catch {
            print("❌ Failed to create WorldAnchor: \(error)")
            print("❌ Error details: \(error.localizedDescription)")
        }
    }
}
