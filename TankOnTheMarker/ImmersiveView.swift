import SwiftUI
import RealityKit
import RealityKitContent

struct ImmersiveView: View {
    @Environment(ImageTrackingManager.self) private var imageTrackingManager
    @Environment(WorldAnchorManager.self) private var worldAnchorManager

    var body: some View {
        RealityView { content in
            print("🎬 ImmersiveView: RealityView make closure started")

            // Create anchor entity with a name for later reference
            let anchorEntity = Entity()
            anchorEntity.name = "TankAnchor"

            // Add a debug sphere that's always visible (1 meter in front of user)
            let debugSphere = ModelEntity(
                mesh: .generateSphere(radius: 0.05),
                materials: [SimpleMaterial(color: .green, isMetallic: false)]
            )
            debugSphere.position = [0, 1.5, -1.0] // 1 meter in front, at eye level
            content.add(debugSphere)
            print("✅ Debug sphere added at [0, 1.5, -1.0]")

            // Add a RED BOX for testing (also at fixed position)
            let redMaterial = UnlitMaterial(color: .red)

            let testRedBox = ModelEntity(
                mesh: .generateBox(size: 0.3), // 30cm - much bigger!
                materials: [redMaterial]
            )
            testRedBox.position = [0.5, 1.5, -1.0] // Right side of green sphere
            content.add(testRedBox)
            print("🟥 Test RED BOX added at [0.5, 1.5, -1.0]")

            // ALWAYS add red box for testing (ignore Tank model for now)
            print("🟥 Adding RED BOX to anchor (ignoring Tank model)")
            addFallbackObject(to: anchorEntity)

            // Add anchor to the scene
            content.add(anchorEntity)
            print("✅ Anchor entity added to scene")
        } update: { content in
            // Position updates only (non-async) for drift correction
            guard let worldTransform = worldAnchorManager.worldAnchorTransform else {
                // No world anchor yet - waiting for marker detection
                return
            }

            guard let anchorEntity = content.entities.first(where: { $0.name == "TankAnchor" }) else {
                print("⚠️ TankAnchor entity not found in update")
                return
            }

            // Update anchor position based on WorldAnchor transform
            anchorEntity.transform = Transform(matrix: worldTransform)

            // Extract position for logging
            let position = worldTransform.columns.3
            print("🔄 RED BOX position updated to: x=\(position.x), y=\(position.y), z=\(position.z)")
        }
        .task {
            print("🚀 ImmersiveView: Starting image tracking...")
            // Start tracking when view appears
            await imageTrackingManager.startTracking(worldAnchorManager: worldAnchorManager)
        }
    }

    // Helper function to add a fallback object when tank model is not available
    private func addFallbackObject(to parent: Entity) {
        print("⚠️ Adding BIG RED BOX to anchor")

        // Create bright red unlit material (always visible, no lighting needed)
        let redMaterial = UnlitMaterial(color: .red)

        let fallbackCube = ModelEntity(
            mesh: .generateBox(size: 0.5), // 50cm - HUGE and visible!
            materials: [redMaterial]
        )
        fallbackCube.position = [0, 0.5, 0] // 50cm above marker (very high!)
        parent.addChild(fallbackCube)
        print("✅ HUGE RED BOX added (50cm cube, 50cm above marker)")
        print("📏 If marker is on floor, box should be at waist level")
    }
}

#Preview {
    ImmersiveView()
}
