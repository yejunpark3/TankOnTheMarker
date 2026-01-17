# 디버깅 가이드 - 어두운 화면 문제 해결

## 문제: 어두운 화면만 보임

앱을 실행했을 때 어두운 화면만 보이는 경우 여러 원인이 있을 수 있습니다. 이 가이드는 단계별로 문제를 진단하고 해결하는 방법을 설명합니다.

## 업데이트된 파일 (2024-01-17)

다음 파일들이 디버깅을 위해 개선되었습니다:

### 1. ImmersiveView.swift
**추가된 기능:**
- ✅ **녹색 구체**: 항상 보이는 디버그 요소 (앞쪽 1미터, 눈높이)
- ✅ **빨간색 큐브**: Tank 모델이 없을 때 대체 표시
- ✅ **상세한 로그**: 각 단계별 이모지 로그
- ✅ **에러 처리**: 모델 로드 실패 시 명확한 메시지

### 2. ContentView.swift
**추가된 기능:**
- ✅ **더 큰 UI**: 명확하게 보이는 버튼과 텍스트
- ✅ **배경색**: 어두운 배경으로 가독성 향상
- ✅ **상태 표시**: 더 눈에 띄는 상태 인디케이터
- ✅ **상세한 로그**: 버튼 클릭 및 화면 표시 로그

## 진단 단계

### 단계 1: Xcode 콘솔 확인

앱을 실행하고 Xcode 콘솔을 열어 로그를 확인하세요:

**예상되는 로그 순서:**
```
✅ ContentView appeared
🚀 Opening immersive space...
📊 Result: opened
✅ Immersive space opened successfully
🎬 ImmersiveView: RealityView make closure started
✅ Debug sphere added at [0, 1.5, -1.0]
📦 Attempting to load Tank model from RealityKitContent...
```

**정상적인 경우 (Tank.usdz 있음):**
```
✅ Tank model loaded successfully!
✅ Tank added to anchor entity
✅ Anchor entity added to scene
🚀 ImmersiveView: Starting image tracking...
```

**Tank.usdz 없는 경우:**
```
❌ Failed to load tank model: [에러 메시지]
⚠️ Adding fallback cube instead of tank
✅ Fallback red cube added
✅ Anchor entity added to scene
```

### 단계 2: 화면 확인 체크리스트

#### A. WindowGroup이 보이는가?
- [ ] "Tank On The Marker" 제목이 보임
- [ ] 🎮 이모지가 보임
- [ ] 파란색 "Start Tank Tracking" 버튼이 보임

**안 보이면:**
- App 파일에서 WindowGroup이 제대로 설정되었는지 확인
- Xcode에서 프로젝트를 Clean Build (⌘⇧K)

#### B. Immersive Space가 열리는가?
버튼을 눌렀을 때:
- [ ] 콘솔에 "🚀 Opening immersive space..." 로그 표시
- [ ] 콘솔에 "✅ Immersive space opened successfully" 로그 표시
- [ ] 버튼 텍스트가 "Exit MR Experience"로 변경

**안 열리면:**
- 콘솔에서 에러 메시지 확인
- Info.plist에 권한 설정 확인
- Entitlements 파일 확인

#### C. 녹색 구체가 보이는가?
Immersive Space가 열린 후:
- [ ] 앞쪽 1미터 거리에 녹색 구체가 보임
- [ ] 콘솔에 "✅ Debug sphere added" 로그 표시

**안 보이면:**
- 고개를 상하좌우로 돌려서 찾아보기
- 구체 위치: 정면, 눈높이, 1미터 전방
- RealityView가 초기화되지 않은 것

#### D. 빨간색 큐브 또는 Tank가 보이는가?
마커를 감지한 후:
- [ ] 빨간색 큐브 (Tank.usdz 없을 때) 또는
- [ ] Tank 모델 (Tank.usdz 있을 때)

**안 보이면:**
- 마커를 아직 감지하지 못함
- 상태가 "⚓ Tank Anchored"인지 확인

## 문제별 해결 방법

### 문제 1: ContentView(윈도우)가 안 보임

**증상:**
- 앱을 실행해도 아무것도 안 보임
- 콘솔에 "✅ ContentView appeared"가 없음

**해결 방법:**
1. TankOnTheMarkerApp.swift 확인:
```swift
@main
struct TankOnTheMarkerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        // ...
    }
}
```

2. Xcode에서 Clean Build:
   - ⌘⇧K (Clean Build Folder)
   - ⌘B (Build)
   - ⌘R (Run)

3. 타겟 설정 확인:
   - Build Settings → Deployment Target → visionOS 2.0+

### 문제 2: Immersive Space가 안 열림

**증상:**
- 버튼을 눌러도 변화 없음
- 콘솔에 "❌ Failed to open immersive space" 표시

**해결 방법:**

1. **권한 확인:**
   - Vision Pro: Settings → Privacy & Security → TankOnTheMarker
   - World Sensing 권한이 허용되었는지 확인

2. **Info.plist 확인:**
```xml
<key>NSWorldSensingUsageDescription</key>
<string>This app needs world sensing to detect markers and place 3D content in your space.</string>
```

3. **Entitlements 확인:**
```xml
<key>com.apple.developer.arkit</key>
<true/>
<key>com.apple.developer.arkit.world-sensing</key>
<true/>
```

4. **App 파일에서 ImmersiveSpace 확인:**
```swift
ImmersiveSpace(id: "ImmersiveSpace") {
    ImmersiveView()
}
.immersionStyle(selection: .constant(.mixed), in: .mixed)
```

### 문제 3: Immersive Space는 열렸지만 아무것도 안 보임

**증상:**
- 버튼이 "Exit MR Experience"로 변경됨
- 콘솔에 RealityView 로그가 있음
- 하지만 녹색 구체도 안 보임

**해결 방법:**

1. **주변을 둘러보기:**
   - 녹색 구체는 정면 1미터 전방, 눈높이에 있음
   - 고개를 상하좌우로 돌려보기
   - 뒤로 한 걸음 물러서기

2. **콘솔 로그 확인:**
```
✅ Debug sphere added at [0, 1.5, -1.0]
```
이 로그가 있으면 구체는 추가된 것

3. **RealityKitContent 패키지 확인:**
   - Xcode에서 File → Packages → Resolve Package Versions
   - RealityKitContent가 제대로 링크되었는지 확인

4. **임시 해결책 - 구체를 더 가깝게:**
   ImmersiveView.swift를 수정:
```swift
debugSphere.position = [0, 0, -0.5] // 50cm 앞
```

### 문제 4: Tank 모델이 안 보임

**증상:**
- 녹색 구체는 보임
- 마커를 감지했지만 Tank가 안 보임
- 콘솔에 "❌ Failed to load tank model" 표시

**원인:**
Tank.usdz 파일이 없거나 잘못된 위치에 있음

**해결 방법:**

1. **Tank.usdz 추가:**
   - 파일 위치: `Packages/RealityKitContent/Sources/RealityKitContent/RealityKitContent.rkassets/Tank.usdz`
   - Xcode에서 해당 폴더에 드래그 앤 드롭
   - "Copy items if needed" 체크

2. **Immersive.usda 확인:**
```usd
def Xform "Tank" (
    references = @Tank.usdz@
)
```

3. **빨간색 큐브 확인:**
   - Tank.usdz가 없으면 빨간색 큐브가 대신 표시됨
   - 큐브가 보이면 RealityView는 정상 작동하는 것
   - Tank.usdz만 추가하면 됨

### 문제 5: 마커를 감지하지 못함

**증상:**
- 상태가 "🔍 Searching for marker..."에서 멈춤
- 마커를 비춰도 반응 없음

**해결 방법:**

1. **marker.png 확인:**
   - 파일 위치: `Assets.xcassets/AR Resources.arresourcegroup/marker.arreferenceimage/marker.png`
   - 파일이 실제로 존재하는지 확인

2. **마커 이미지 요구사항:**
   - 고대비 이미지 (흑백 권장)
   - 비대칭 패턴
   - 1024x1024px 이상
   - 실제 크기: 20cm로 인쇄

3. **콘솔 로그 확인:**
```
Loaded 1 reference images
```
이 로그가 없으면 마커 이미지가 로드되지 않은 것

4. **임시 테스트 - 마커 없이 큐브 표시:**
   WorldAnchorManager.swift에서 테스트:
```swift
// 테스트용: 마커 없이 고정 위치에 표시
let testTransform = simd_float4x4(
    SIMD4<Float>(1, 0, 0, 0),
    SIMD4<Float>(0, 1, 0, 0),
    SIMD4<Float>(0, 0, 1, 0),
    SIMD4<Float>(0, 1.5, -1, 1)  // 앞쪽 1m, 눈높이
)
```

## 체크리스트 요약

실행 전 확인:
- [ ] Xcode 프로젝트가 정상적으로 빌드됨
- [ ] Info.plist에 권한 설정됨
- [ ] Entitlements에 ARKit 권한 설정됨
- [ ] Vision Pro에서 개발자 모드 활성화
- [ ] Vision Pro에서 권한 허용됨

실행 후 확인:
- [ ] ContentView가 표시됨 (제목과 버튼)
- [ ] 버튼을 누르면 Immersive Space 열림
- [ ] 녹색 구체가 보임 (앞쪽 1미터)
- [ ] 상태가 "🔍 Searching for marker..."로 변경

마커 감지 후:
- [ ] 상태가 "✅ Marker Found!"로 변경
- [ ] 상태가 "⚓ Tank Anchored"로 변경
- [ ] 빨간색 큐브 또는 Tank 모델이 표시됨

## 유용한 콘솔 명령어

Xcode 콘솔에서 로그 필터링:
```
✅  - 성공 메시지만 보기
❌  - 에러 메시지만 보기
🎬  - RealityView 관련
🚀  - 추적 시작
```

## 추가 도움말

### Simulator vs 실제 기기
- ⚠️ ARKit는 Simulator에서 작동하지 않습니다
- 반드시 물리적 Apple Vision Pro에서 테스트해야 합니다

### 빌드 정리
문제가 계속되면:
1. ⌘⇧K - Clean Build Folder
2. Xcode 종료
3. `~/Library/Developer/Xcode/DerivedData` 폴더의 프로젝트 폴더 삭제
4. Xcode 재시작 후 빌드

### 패키지 재설정
RealityKitContent 패키지 문제:
1. File → Packages → Reset Package Caches
2. File → Packages → Resolve Package Versions
3. 프로젝트 클린 빌드

## 성공 확인

모든 것이 정상적으로 작동하면 다음과 같이 보여야 합니다:

1. **ContentView (Window)**
   - 🎮 이모지
   - "Tank On The Marker" 제목
   - 파란색 버튼

2. **Immersive Space 열림**
   - 앞쪽 1미터에 녹색 구체 (항상 보임)
   - 상태: "🔍 Searching for marker..."

3. **마커 감지 후**
   - 상태: "⚓ Tank Anchored"
   - 마커 위치에 빨간색 큐브 (또는 Tank 모델)

4. **콘솔 로그**
```
✅ ContentView appeared
🚀 Opening immersive space...
✅ Immersive space opened successfully
🎬 ImmersiveView: RealityView make closure started
✅ Debug sphere added at [0, 1.5, -1.0]
📦 Attempting to load Tank model from RealityKitContent...
[Tank 로드 성공 또는 fallback 큐브]
✅ Anchor entity added to scene
🚀 ImmersiveView: Starting image tracking...
Loaded 1 reference images
ARKit session started - searching for marker...
```

## 여전히 문제가 있나요?

다음 정보를 수집해서 질문하세요:
1. Xcode 콘솔의 전체 로그
2. 어느 단계에서 멈추는지
3. 에러 메시지 (있다면)
4. 녹색 구체가 보이는지
5. marker.png와 Tank.usdz 파일이 있는지

---

**마지막 업데이트:** 2024-01-17
**버전:** 디버그 개선 버전 v1.1
