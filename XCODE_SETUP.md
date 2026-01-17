# Xcode 프로젝트 설정 가이드

## 🎯 새 파일 추가하기

프로젝트에 다음 두 파일을 추가해야 합니다:
- `ImageTrackingManager.swift`
- `WorldAnchorManager.swift`

이 파일들은 이미 폴더에 있지만, Xcode 프로젝트에 **수동으로 추가**해야 합니다.

---

## 📋 단계별 가이드

### 1단계: Xcode 열기
```bash
# 더블클릭 또는 터미널에서:
open /Users/yejunpark/Desktop/VisionAnc/TankOnTheMarker/TankOnTheMarker.xcodeproj
```

### 2단계: 프로젝트 구조 확인

**Project Navigator (⌘1)**에서 현재 파일 목록:
```
📁 TankOnTheMarker
  ├── 📄 AppModel.swift
  ├── 📄 AVPlayerView.swift
  ├── 📄 AVPlayerViewModel.swift
  ├── 📄 ContentView.swift              ✅ 업데이트됨
  ├── 📄 ImmersiveView.swift            ✅ 업데이트됨
  ├── 📄 TankOnTheMarkerApp.swift       ✅ 업데이트됨
  ├── 📄 ToggleImmersiveSpaceButton.swift
  ├── ❓ ImageTrackingManager.swift     ← 추가 필요!
  ├── ❓ WorldAnchorManager.swift       ← 추가 필요!
  ├── 📁 Assets.xcassets
  └── 📄 Info.plist
```

### 3단계: 파일 추가

#### 방법 1: 드래그 앤 드롭 (추천)
1. **Finder** 열기
2. `/Users/yejunpark/Desktop/VisionAnc/TankOnTheMarker/TankOnTheMarker/` 이동
3. **다음 파일들을 Xcode Project Navigator로 드래그:**
   - `ImageTrackingManager.swift`
   - `WorldAnchorManager.swift`
4. **드롭할 때 나타나는 옵션:**
   - ✅ "Copy items if needed" → **체크 해제** (이미 폴더에 있음)
   - ✅ "Add to targets" → **TankOnTheMarker 체크**
   - ✅ "Create groups" → **선택**
5. **Finish 클릭**

#### 방법 2: Add Files 메뉴
1. **Xcode에서 TankOnTheMarker 그룹 선택** (왼쪽 패널)
2. **File > Add Files to "TankOnTheMarker"...** (⌥⌘A)
3. **파일 선택:**
   - `ImageTrackingManager.swift`
   - `WorldAnchorManager.swift`
   - (⌘ 누르고 클릭하면 여러 파일 선택)
4. **옵션:**
   - ✅ "Add to targets: TankOnTheMarker" 체크
   - ❌ "Copy items if needed" 체크 해제
   - ⚪ "Create groups" 선택
5. **Add 클릭**

### 4단계: Target Membership 확인

파일이 추가되었으면:
1. **각 파일 선택** (ImageTrackingManager.swift)
2. **File Inspector 열기** (⌘⌥1)
3. **"Target Membership" 확인:**
   - ✅ TankOnTheMarker - **체크되어야 함**
   - ❌ TankOnTheMarkerTests - 체크 해제
4. 같은 방법으로 WorldAnchorManager.swift도 확인

---

## 🔧 RealityKitContent 패키지 확인

### Package Dependencies 확인:
1. **Project Settings** (왼쪽 패널에서 프로젝트 선택)
2. **Project > Package Dependencies 탭**
3. **RealityKitContent가 있어야 함:**
   ```
   RealityKitContent
   /Users/yejunpark/Desktop/VisionAnc/TankOnTheMarker/Packages/RealityKitContent
   ```

### 없으면 추가:
1. **"+" 버튼 클릭**
2. **"Add Local..." 선택**
3. `/Users/yejunpark/Desktop/VisionAnc/TankOnTheMarker/Packages/RealityKitContent` 선택
4. **Add Package**

### Target에 링크 확인:
1. **Project Settings > TankOnTheMarker target**
2. **General > Frameworks, Libraries, and Embedded Content**
3. **RealityKitContent가 있어야 함**
4. 없으면 "+" 클릭하여 추가

---

## 🎯 빌드 설정 확인

### Build Settings:
1. **Project Settings > TankOnTheMarker target**
2. **Build Settings 탭**
3. **중요 설정 확인:**

#### Deployment:
- **iOS Deployment Target**: (없음 - visionOS 프로젝트)
- **visionOS Deployment Target**: 2.0 이상

#### Swift Compiler:
- **Swift Language Version**: Swift 6

#### Architectures:
- **Build Active Architecture Only (Debug)**: Yes
- **Architectures**: arm64

---

## ✅ 최종 확인

### Project Navigator에서 체크:
```
📁 TankOnTheMarker
  ├── 📄 ContentView.swift              ✅ 수정됨
  ├── 📄 ImmersiveView.swift            ✅ 수정됨
  ├── 📄 TankOnTheMarkerApp.swift       ✅ 수정됨
  ├── 📄 ImageTrackingManager.swift     ✅ 새로 추가됨
  ├── 📄 WorldAnchorManager.swift       ✅ 새로 추가됨
  ├── 📁 Assets.xcassets
  │   └── 📁 AR Resources.arresourcegroup
  │       └── 📁 marker.arreferenceimage
  │           └── 🖼️ marker.png         ✅ 있음
  └── 📄 Info.plist                     ✅ 수정됨

📦 Packages
  └── RealityKitContent
      └── Sources/RealityKitContent
          └── RealityKitContent.rkassets
              └── Immersive.usda        ✅ 있음
```

---

## 🚀 빌드하기

모든 설정이 완료되었으면:

### 1. Clean Build Folder
```
⌘⇧K
```

### 2. Build
```
⌘B
```

### 3. 빌드 성공 확인
- **하단 상태바**: "Build Succeeded" 표시
- **Issue Navigator (⌘4)**: 에러 없음 (경고는 무시 가능)

### 4. Vision Pro에서 실행
```
⌘R
```

---

## ❌ 일반적인 문제들

### 문제 1: "Cannot find type 'ImageTrackingManager' in scope"
**원인:** 파일이 타겟에 추가되지 않음

**해결:**
1. ImageTrackingManager.swift 선택
2. File Inspector (⌘⌥1)
3. Target Membership > TankOnTheMarker 체크

### 문제 2: "No such module 'RealityKitContent'"
**원인:** 패키지가 타겟에 링크되지 않음

**해결:**
1. Project Settings > TankOnTheMarker target
2. General > Frameworks, Libraries, and Embedded Content
3. "+" 클릭 > RealityKitContent 추가

### 문제 3: ARKit 관련 빨간 에러들 (SourceKit)
**원인:** macOS 환경에서 visionOS API 분석

**해결:** **무시!** Vision Pro 타겟으로 빌드하면 정상 작동

### 문제 4: "Signing requires a development team"
**원인:** Team 설정 안 됨

**해결:**
1. Project Settings > TankOnTheMarker target
2. Signing & Capabilities
3. Team 선택

---

## 🎉 성공 확인

### 빌드 성공 후:
1. ✅ Vision Pro에서 앱 실행
2. ✅ 🎮 이모지와 "Tank On The Marker" 제목 보임
3. ✅ 파란색 "Start Tank Tracking" 버튼
4. ✅ 버튼 클릭 → Immersive Space 열림
5. ✅ 녹색 구체 보임 (앞쪽 1미터)

### 콘솔 로그:
```
✅ ContentView appeared
🚀 Opening immersive space...
✅ Immersive space opened successfully
🎬 ImmersiveView: RealityView make closure started
✅ Debug sphere added at [0, 1.5, -1.0]
✅ ARKit authorization granted
✅ Loaded 1 reference images
ARKit session started - searching for marker...
```

---

**파일 추가가 완료되면 빌드하세요!** 🚀
