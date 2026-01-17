# 빌드 방법 - ImageTrackingManager 에러 해결

## ⚠️ 중요: SourceKit 에러는 무시해도 됩니다

Xcode에서 보이는 다음 에러들은 **SourceKit이 macOS 환경에서 분석**하기 때문에 나타나는 것입니다:

```
❌ 'ARKitSession' is only available in macOS 26.0 or newer
❌ 'ImageTrackingProvider' is unavailable in macOS
❌ 'WorldTrackingProvider' is only available in macOS 26.0 or newer
```

**이것들은 실제 에러가 아닙니다!** visionOS 타겟으로 빌드하면 정상 작동합니다.

---

## ✅ 올바른 빌드 방법

### 1단계: Xcode에서 프로젝트 열기
```
/Users/yejunpark/Desktop/VisionAnc/TankOnTheMarker/TankOnTheMarker.xcodeproj
```

### 2단계: 빌드 타겟 확인
- Xcode 상단의 타겟 선택 메뉴 확인
- **반드시 Apple Vision Pro** 선택 (Simulator는 안 됨)
- "My Mac (Designed for iPad)" 같은 것 선택하면 에러 남

### 3단계: 새 파일 추가 확인

Xcode 프로젝트에 다음 파일들이 추가되었는지 확인:

#### 추가되어야 할 파일:
- ✅ `ImageTrackingManager.swift` (새로 추가)
- ✅ `WorldAnchorManager.swift` (새로 추가)

#### 확인 방법:
1. Project Navigator (⌘1)에서 파일 목록 확인
2. 없으면 수동으로 추가:
   - 마우스 우클릭 → "Add Files to TankOnTheMarker..."
   - `ImageTrackingManager.swift` 선택
   - `WorldAnchorManager.swift` 선택
   - "Copy items if needed" 체크 해제 (이미 폴더에 있음)
   - Target "TankOnTheMarker" 체크

### 4단계: Clean Build
```
⌘⇧K  (Clean Build Folder)
⌘B   (Build)
```

### 5단계: Vision Pro에서 실행
```
⌘R   (Run)
```

---

## 🔍 파일 추가 상세 가이드

### ImageTrackingManager.swift가 프로젝트에 없는 경우:

1. **Xcode에서 TankOnTheMarker 그룹 선택**
2. **File > Add Files to "TankOnTheMarker"...**
3. **다음 파일들 선택:**
   ```
   /Users/yejunpark/Desktop/VisionAnc/TankOnTheMarker/TankOnTheMarker/ImageTrackingManager.swift
   /Users/yejunpark/Desktop/VisionAnc/TankOnTheMarker/TankOnTheMarker/WorldAnchorManager.swift
   ```
4. **옵션 설정:**
   - ✅ "Add to targets: TankOnTheMarker" 체크
   - ❌ "Copy items if needed" 체크 해제 (이미 폴더에 있음)
   - ⚪ "Create groups" 선택
5. **Add 클릭**

---

## 🎯 빌드 성공 확인

### 빌드가 성공하면:
```
Build succeeded
```

### 앱이 실행되면:
1. ✅ ContentView가 보임 (🎮 이모지)
2. ✅ "Start Tank Tracking" 버튼
3. ✅ 버튼 클릭 → Immersive Space 열림
4. ✅ 녹색 구체 보임 (앞쪽 1미터)

### 콘솔 로그:
```
✅ ContentView appeared
🚀 Opening immersive space...
✅ Immersive space opened successfully
🎬 ImmersiveView: RealityView make closure started
✅ Debug sphere added at [0, 1.5, -1.0]
✅ ARKit authorization granted
✅ Loaded 1 reference images
```

---

## ❌ 여전히 빌드 에러가 나는 경우

### 에러 1: "Cannot find type 'ImageTrackingManager' in scope"
**원인:** 파일이 타겟에 추가되지 않음

**해결:**
1. Project Navigator에서 `ImageTrackingManager.swift` 선택
2. File Inspector (⌘⌥1) 열기
3. "Target Membership" 섹션에서 "TankOnTheMarker" 체크

### 에러 2: "No such module 'RealityKitContent'"
**원인:** RealityKitContent 패키지가 제대로 링크되지 않음

**해결:**
1. Project Settings → TankOnTheMarker target
2. General → Frameworks, Libraries, and Embedded Content
3. "+" 클릭 → RealityKitContent 추가

### 에러 3: ARKit 관련 에러 (SourceKit 에러)
**원인:** macOS 환경에서 visionOS API 분석

**해결:** 무시하고 빌드! Vision Pro 타겟으로 빌드하면 정상 작동

---

## 🔧 완전 초기화 방법

모든 것이 작동하지 않으면:

### 1. Xcode 완전 종료
```bash
pkill Xcode
```

### 2. Derived Data 삭제
```bash
rm -rf ~/Library/Developer/Xcode/DerivedData/TankOnTheMarker-*
```

### 3. 프로젝트 재오픈
```bash
open /Users/yejunpark/Desktop/VisionAnc/TankOnTheMarker/TankOnTheMarker.xcodeproj
```

### 4. Clean Build
```
⌘⇧K → ⌘B
```

---

## 📱 Vision Pro 설정

### 개발자 모드 활성화:
1. Vision Pro: Settings → Privacy & Security
2. Developer Mode → ON
3. Vision Pro 재시작

### 권한 허용:
1. Vision Pro: Settings → Privacy & Security
2. World Sensing → TankOnTheMarker → ON

---

## ✅ 최종 체크리스트

빌드 전 확인:
- [ ] Vision Pro가 연결되어 있음
- [ ] Xcode에서 Vision Pro 타겟 선택됨
- [ ] ImageTrackingManager.swift가 프로젝트에 추가됨
- [ ] WorldAnchorManager.swift가 프로젝트에 추가됨
- [ ] 두 파일의 Target Membership이 체크됨
- [ ] RealityKitContent 패키지가 링크됨

빌드 시:
- [ ] ⌘⇧K (Clean Build)
- [ ] ⌘B (Build) - 성공해야 함
- [ ] ⌘R (Run) - Vision Pro에서 실행

실행 후:
- [ ] 🎮 이모지와 버튼이 보임
- [ ] 버튼 클릭하면 Immersive Space 열림
- [ ] 녹색 구체가 보임
- [ ] 콘솔에 ✅ 로그들이 보임

---

## 💡 핵심 포인트

1. **SourceKit 에러는 무시**: visionOS API는 macOS에서 분석 안 됨
2. **Vision Pro 타겟 필수**: Simulator나 Mac에서는 ARKit 안 됨
3. **파일 추가 확인**: 새 Swift 파일들이 타겟에 포함되어야 함
4. **Clean Build**: 문제 있으면 항상 Clean Build 먼저

---

**준비되었으면 빌드하세요!** 🚀
