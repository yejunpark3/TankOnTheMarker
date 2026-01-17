# Quick Setup Guide for TankOnTheMarker

## Overview
All source files have been created. You now need to create an Xcode project and add these files to it.

## Option 1: Create New Xcode Project (Recommended)

### Step 1: Create visionOS Project
1. Open Xcode
2. File > New > Project
3. Select **visionOS** > **App**
4. Fill in details:
   - Product Name: **TankOnTheMarker**
   - Team: Your team
   - Organization Identifier: Your identifier
   - Interface: **SwiftUI**
   - Language: **Swift**
5. Save in a temporary location (e.g., Desktop/TempProject)

### Step 2: Replace Default Files
1. Close Xcode
2. In Finder, navigate to your new TankOnTheMarker project folder
3. Delete these default files:
   - `ContentView.swift`
   - `ImmersiveView.swift`
   - `TankOnTheMarkerApp.swift`
4. Copy all files from `VisionMarkerTracking/TankOnTheMarker/TankOnTheMarker/` to your project folder
5. Reopen the project in Xcode

### Step 3: Add RealityKitContent Package
1. In Xcode, File > Add Package Dependencies
2. Click **Add Local...**
3. Navigate to `VisionMarkerTracking/Packages/RealityKitContent`
4. Click **Add Package**
5. Ensure it's linked to the TankOnTheMarker target

### Step 4: Configure Project Settings
1. Select project in navigator
2. Select **TankOnTheMarker** target
3. **Signing & Capabilities** tab:
   - Select your team
   - Verify `com.apple.developer.arkit` capability exists
   - Verify `com.apple.developer.arkit.world-sensing` exists
4. **Info** tab:
   - Verify `NSWorldSensingUsageDescription` exists
5. **Build Settings** tab:
   - Minimum Deployment: **visionOS 2.0** or later

### Step 5: Add Required Assets

#### Add Marker Image
1. In Xcode, open `Assets.xcassets`
2. Navigate to `AR Resources` > `marker`
3. Drag your marker image (marker.png) into the image well
4. Verify Physical Width is 0.2 meters

#### Add Tank Model
1. In Project Navigator, navigate to:
   `Packages/RealityKitContent/Sources/RealityKitContent/RealityKitContent.rkassets/`
2. Drag your `Tank.usdz` file into this folder
3. When prompted, select **Copy items if needed**

### Step 6: Build and Test
1. Connect Apple Vision Pro device
2. Select device as target
3. Press ⌘R to build and run
4. Grant permissions when prompted

## Option 2: Import Files into Existing Project

If you already have a visionOS project:

### Step 1: Copy Swift Files
Copy these files into your project:
- `ImageTrackingManager.swift`
- `WorldAnchorManager.swift`
- `ContentView.swift`
- `ImmersiveView.swift`
- `TankOnTheMarkerApp.swift` (or merge with your existing App file)

### Step 2: Configure Permissions
Merge contents from:
- `Info.plist` → Add NSWorldSensingUsageDescription
- `TankOnTheMarker.entitlements` → Add ARKit capabilities

### Step 3: Add Assets
- Copy `AR Resources.arresourcegroup` into your Assets.xcassets
- Add your marker.png image
- Add RealityKitContent package as local dependency
- Add Tank.usdz model

## Required Assets to Provide

### 1. Marker Image (marker.png)
- **Location**: `Assets.xcassets/AR Resources.arresourcegroup/marker.arreferenceimage/`
- **Requirements**:
  - High-contrast image with distinct features
  - 1024x1024 pixels or larger
  - PNG format
  - Will be detected at 20cm physical size

**Marker Creation Tips**:
- Use QR code-like patterns
- Asymmetric designs work best
- Avoid symmetrical patterns
- High contrast (black/white) preferred
- Can use logos, graphics, or custom designs

### 2. Tank 3D Model (Tank.usdz)
- **Location**: `Packages/RealityKitContent/Sources/RealityKitContent/RealityKitContent.rkassets/`
- **Requirements**:
  - USDZ format
  - Meters scale (1 unit = 1 meter)
  - Pivot at base of model
  - Under 100K polygons
  - Textured (optional)

**Model Sources**:
- **Free Models**:
  - Sketchfab.com (search "tank", filter "Downloadable")
  - TurboSquid.com (free section)
  - Apple's sample assets
- **Create Your Own**:
  - Blender: Model > Export > USD
  - Reality Composer Pro
  - Apple Reality Converter (converts OBJ, FBX, etc.)

## Verification

After setup, verify:
- [ ] Project compiles without errors
- [ ] All 5 Swift files are in target membership
- [ ] Info.plist has world sensing description
- [ ] Entitlements have ARKit capabilities
- [ ] marker.png exists in AR Resources
- [ ] Tank.usdz exists in .rkassets folder
- [ ] RealityKitContent package is linked

## Build Targets

Set deployment target:
- **Minimum**: visionOS 2.0
- **Recommended**: visionOS 2.6 (for latest features)

## Common Issues

### "ARKitSession not available"
- Ensure target is visionOS, not macOS
- Check minimum deployment target

### "RealityKitContent module not found"
- Add package as local dependency
- Verify package is linked to target

### "Marker image not found"
- Check AR Resources group name exactly matches "AR Resources"
- Ensure marker.arreferenceimage contains marker.png

### "Model not loading"
- Verify Tank.usdz is in .rkassets folder
- Check file is included in Copy Bundle Resources

## Testing on Device

**Important**: ARKit requires physical Apple Vision Pro. Simulator will not work for AR features.

1. Connect Vision Pro via USB-C or WiFi
2. Enable Developer Mode on Vision Pro:
   - Settings > Privacy & Security > Developer Mode
3. Select device in Xcode
4. Build and run

## Next Steps

After successful build:
1. Print your marker at 20cm size
2. Launch app and tap "Start Tank Tracking"
3. Point Vision Pro at marker
4. Watch tank appear and remain anchored
5. Move or remove marker - tank stays in place!

## Support

See README.md for detailed documentation, troubleshooting, and architecture details.
