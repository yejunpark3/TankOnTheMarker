# TankOnTheMarker - visionOS Vision Marker Tracking

A visionOS app that detects a marker image **once** using ARKit, creates a fixed world anchor at that position, and renders a 3D tank model in mixed reality above the anchor. The marker is only used for initial positioning - after detection, the tank stays at the fixed world anchor location regardless of marker movement or removal.

## Features

- **One-Time Marker Detection**: Uses ImageTrackingProvider to detect marker only once
- **Fixed World Anchor**: Tank remains at world position after initial placement
- **Automatic Tracking Stop**: Image tracking automatically stops after first detection to save resources
- **Drift Correction**: WorldAnchor provides minor position updates from ARKit
- **Status UI**: Real-time tracking status with color indicators
- **Mixed Reality**: Uses `.mixed` immersion style for proper MR rendering

## Requirements

- Xcode 16.0 or later
- visionOS 2.6 SDK
- Physical Apple Vision Pro device (ARKit doesn't work in simulator)
- Marker image (high-contrast, 20cm or larger recommended)
- Tank 3D model in USDZ format

## Project Structure

```
TankOnTheMarker/
├── TankOnTheMarker/
│   ├── TankOnTheMarkerApp.swift              # App entry point
│   ├── ContentView.swift                     # Control UI
│   ├── ImmersiveView.swift                   # RealityView rendering
│   ├── ImageTrackingManager.swift            # ARKit image tracking
│   ├── WorldAnchorManager.swift              # World anchor management
│   ├── Info.plist                            # Permissions
│   ├── TankOnTheMarker.entitlements          # Entitlements
│   └── Assets.xcassets/
│       └── AR Resources.arresourcegroup/
│           └── marker.arreferenceimage/      # Add marker.png here
└── Packages/
    └── RealityKitContent/
        └── Sources/RealityKitContent/
            └── RealityKitContent.rkassets/
                ├── Immersive.usda            # Scene definition
                └── Tank.usdz                 # Add 3D model here
```

## Setup Instructions

### 1. Open in Xcode

1. Open Xcode
2. Select **File > Open**
3. Navigate to `TankOnTheMarker/TankOnTheMarker` folder
4. Create a new visionOS App project named "TankOnTheMarker" and copy these files into it

**OR** manually create an Xcode project:

1. File > New > Project
2. Select **visionOS > App**
3. Name: "TankOnTheMarker"
4. Interface: SwiftUI
5. Language: Swift
6. Include Tests: Optional
7. Copy all files from `TankOnTheMarker/TankOnTheMarker/` into the project
8. Add the `Packages/RealityKitContent` package as a local Swift package

### 2. Configure Project Settings

1. **Target Settings**:
   - Minimum Deployment: visionOS 2.6
   - Supported Destinations: Apple Vision Pro

2. **Info.plist**: Already configured with world sensing permission

3. **Entitlements**: Already configured with ARKit permissions

4. **Add RealityKitContent Package**:
   - File > Add Package Dependencies
   - Add Local > Select `Packages/RealityKitContent`
   - Link to target

### 3. Add Marker Image

1. Navigate to `TankOnTheMarker/Assets.xcassets/AR Resources.arresourcegroup/marker.arreferenceimage/`
2. Add your marker image as **marker.png**
3. Requirements:
   - High-contrast image with distinct features
   - Recommended size: 1024x1024 pixels or larger
   - PNG format
   - Physical width: 0.2 meters (20cm) - already configured

### 4. Add Tank 3D Model

1. Navigate to `Packages/RealityKitContent/Sources/RealityKitContent/RealityKitContent.rkassets/`
2. Add your 3D tank model as **Tank.usdz**
3. Requirements:
   - USD/USDZ format
   - Model in meters scale with pivot at base
   - Under 100K polygons for performance
   - Use texture atlases for efficiency

**Model Sources**:
- Create in Blender/Maya and export as USDZ
- Download from Sketchfab or TurboSquid
- Use Apple's Reality Converter to convert formats

### 5. Build and Run

1. Connect Apple Vision Pro
2. Select device as build target
3. Build and run (⌘R)
4. Grant permissions when prompted

## Usage

1. **Launch App**: Tap "Start Tank Tracking"
2. **Scan Marker**: Point your Vision Pro at the marker image
3. **Wait for Detection**: Status shows "Searching for marker..."
4. **Marker Found**: Status turns green "Marker Found!"
5. **Tank Anchored**: Tank appears at marker position, status shows "Tank Anchored"
6. **Fixed Position**: Tank stays in place even if marker moves or is removed

## How It Works

### One-Time Detection Flow

1. `ImageTrackingProvider` monitors for marker with reference image
2. On **first** detection (.added event), extract `originFromAnchorTransform`
3. Create permanent `WorldAnchor` at marker's transform position
4. **Stop image tracking** by re-running session with only `WorldTrackingProvider`
5. Render tank using `Entity` positioned at fixed world anchor
6. Tank remains at world anchor regardless of marker visibility

### Key Components

- **ImageTrackingManager.swift**: Handles marker detection and coordinates tracking
  - Uses `@Observable` macro (not ObservableObject)
  - Monitors `anchorUpdates` for FIRST detection only
  - Stops tracking after anchor creation

- **WorldAnchorManager.swift**: Manages world anchor
  - Creates `WorldAnchor` using `addAnchor(_:)` method
  - Monitors for drift correction updates
  - Provides transform to RealityView

- **ImmersiveView.swift**: Renders 3D content
  - Uses regular `Entity()` (not AnchorEntity)
  - Loads model once in `make` closure
  - Updates position in `update` closure

## Technical Details

### visionOS 2.6 Features Used

- **ImageTrackingProvider**: Detects marker image once
- **WorldTrackingProvider**: Maintains world anchor position
- **WorldAnchor**: Fixed world position with drift correction
- **Mixed Immersion**: `.mixed` style for MR rendering
- **@Observable**: Modern state management (not @ObservableObject)

### API Corrections from Plan

| Component | Incorrect | Correct |
|-----------|-----------|---------|
| WorldAnchor creation | `provider.add(anchor:)` | `provider.addAnchor(_:)` |
| Anchor entity | `AnchorEntity(.world(transform:))` | `Entity()` + Transform |
| Immersion style | `.full` | `.mixed` |
| State management | `@StateObject` | `@State` + `@Observable` |
| Environment injection | `.environmentObject()` | `.environment()` |
| Environment access | `@EnvironmentObject` | `@Environment` |

## Verification Checklist

### Basic Setup
- [ ] Project compiles without errors
- [ ] Info.plist and entitlements configured
- [ ] AR Resources contains marker.png
- [ ] RealityKitContent contains Tank.usdz
- [ ] Package resolves correctly

### Runtime Testing
- [ ] App launches and shows ContentView
- [ ] Permission prompt appears
- [ ] Immersive space opens
- [ ] Status shows "Searching for marker..."

### Marker Detection
- [ ] ImageAnchor detected when marker appears (check console)
- [ ] Status updates to "Marker Found!"
- [ ] WorldAnchor created (verify in console)
- [ ] Image tracking stops
- [ ] Status updates to "Anchored" (green)

### 3D Rendering
- [ ] Tank loads from package
- [ ] Tank appears at marker position
- [ ] Tank properly scaled (~10cm)
- [ ] Tank positioned 5cm above marker
- [ ] Tank orientation matches marker

### Fixed Anchor Behavior
- [ ] Tank position fixed after placement
- [ ] Tank does NOT move when marker moves
- [ ] Tank remains when marker removed
- [ ] Image tracking stopped after detection
- [ ] Tank stays at world anchor

## Troubleshooting

### Marker Not Detecting
- Ensure marker.png exists in correct location
- Use high-contrast, feature-rich image
- Print marker at 20cm size or larger
- Ensure good lighting conditions
- Check console for "Loaded X reference images"

### Model Not Appearing
- Verify Tank.usdz exists in .rkassets folder
- Check console for "Tank model loaded successfully"
- Ensure RealityKitContent package is linked
- Verify model is valid USDZ format

### Permission Denied
- Check Info.plist has NSWorldSensingUsageDescription
- Check entitlements have ARKit permissions
- Go to Settings > Privacy > World Sensing
- Enable for TankOnTheMarker

### Compilation Errors
- Ensure visionOS 2.6 SDK or later
- Check minimum deployment target
- Verify all files are in target membership
- Clean build folder (⌘⇧K)

## Performance Tips

- High-contrast marker (20cm+) for reliable detection
- Keep model under 100K polygons
- No continuous updates - position is fixed
- Load models asynchronously
- Image tracking stops after detection (saves power)

## Console Logs

Expected logs during operation:
```
Loaded 1 reference images
ARKit session started - searching for marker...
Marker detected! Transform: [...]
WorldAnchor created successfully at position: [...]
Stopping image tracking...
Image tracking stopped. Tank now anchored to world position.
Tank model loaded successfully
```

## License

This project is created for educational purposes.

## Credits

Implementation based on Apple WWDC sessions:
- WWDC24: "Explore object tracking for visionOS"
- WWDC25: "What's new in visionOS 26"
- Apple Developer Documentation
