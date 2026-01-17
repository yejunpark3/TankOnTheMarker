# Info.plist 수정 완료 - Immersive Space 에러 해결

## ❌ 에러 메시지
```
Unable to open an immersive space when the app does not support multiple scenes.
Set UIApplicationSupportsMultipleScenes to YES in the UIApplicationSceneManifest
dictionary in your Info.plist
```

## ✅ 해결 완료

Info.plist에 다음 설정을 추가했습니다:

```xml
<key>UIApplicationSceneManifest</key>
<dict>
    <key>UIApplicationSupportsMultipleScenes</key>
    <true/>
    <key>UISceneConfigurations</key>
    <dict>
        <key>UIWindowSceneSessionRoleApplication</key>
        <array>
            <dict>
                <key>UISceneConfigurationName</key>
                <string>Default Configuration</string>
                <key>UISceneDelegateClassName</key>
                <string>$(PRODUCT_MODULE_NAME).SceneDelegate</string>
            </dict>
        </array>
    </dict>
</dict>
```

---

## 🔧 무엇이 추가되었나?

### 1. UIApplicationSupportsMultipleScenes
- **값**: `true`
- **의미**: 앱이 여러 Scene을 동시에 표시할 수 있음
- **필요한 이유**: Immersive Space는 별도의 Scene이므로 WindowGroup과 동시에 실행하려면 필수

### 2. UISceneConfigurations
- **역할**: Scene의 구성 정보 정의
- **visionOS에서**: WindowGroup과 ImmersiveSpace를 동시에 사용하기 위해 필요

---

## 📱 완전한 Info.plist 구조

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <!-- ARKit 권한 -->
    <key>NSWorldSensingUsageDescription</key>
    <string>This app needs world sensing to detect markers and place 3D content in your space.</string>

    <!-- Scene 구성 (Immersive Space를 위해 필수) -->
    <key>UIApplicationSceneManifest</key>
    <dict>
        <key>UIApplicationSupportsMultipleScenes</key>
        <true/>
        <key>UISceneConfigurations</key>
        <dict>
            <key>UIWindowSceneSessionRoleApplication</key>
            <array>
                <dict>
                    <key>UISceneConfigurationName</key>
                    <string>Default Configuration</string>
                    <key>UISceneDelegateClassName</key>
                    <string>$(PRODUCT_MODULE_NAME).SceneDelegate</string>
                </dict>
            </array>
        </dict>
    </dict>
</dict>
</plist>
```

---

## 🚀 다음 단계

### 1. Xcode에서 Clean Build
```
⌘⇧K  (Clean Build Folder)
```

### 2. 다시 빌드
```
⌘B   (Build)
```

### 3. Vision Pro에서 실행
```
⌘R   (Run)
```

### 4. 버튼 클릭
"Start Tank Tracking" 버튼 클릭 → Immersive Space가 정상적으로 열려야 함!

---

## 🎯 이제 기대되는 동작

### 1. 앱 시작
- ✅ WindowGroup 표시
- ✅ 🎮 이모지와 버튼 보임

### 2. 버튼 클릭
- ✅ Immersive Space 열림 (에러 없음!)
- ✅ 녹색 구체 🟢 나타남 (앞쪽 1미터)
- ✅ WindowGroup과 Immersive Space 동시에 실행

### 3. 콘솔 로그
```
✅ ContentView appeared
🚀 Opening immersive space...
✅ Immersive space opened successfully  ← 이제 성공!
🎬 ImmersiveView: RealityView make closure started
✅ Debug sphere added at [0, 1.5, -1.0]
```

---

## 💡 왜 이 설정이 필요한가?

### visionOS의 Scene 시스템

1. **WindowGroup**: 2D 윈도우 (기본 UI)
2. **ImmersiveSpace**: 3D 몰입형 공간 (Mixed Reality)

이 두 가지를 **동시에 실행**하려면:
- ✅ `UIApplicationSupportsMultipleScenes = true` 필요
- ✅ Scene Configuration 정의 필요

### 다른 플랫폼과의 차이

- **iOS/iPadOS**: 선택사항 (멀티태스킹용)
- **visionOS**: **필수** (WindowGroup + ImmersiveSpace)

---

## 📋 수정 전후 비교

### 수정 전 (에러 발생)
```xml
<dict>
    <key>NSWorldSensingUsageDescription</key>
    <string>...</string>
    <!-- Scene 설정 없음 ❌ -->
</dict>
```

### 수정 후 (정상 작동)
```xml
<dict>
    <key>NSWorldSensingUsageDescription</key>
    <string>...</string>

    <key>UIApplicationSceneManifest</key>
    <dict>
        <key>UIApplicationSupportsMultipleScenes</key>
        <true/>
        <!-- Scene 구성 추가 ✅ -->
    </dict>
</dict>
```

---

## 🔍 문제 해결

### 여전히 에러가 나는 경우

#### 1. Info.plist가 타겟에 포함되었는지 확인
- File Inspector (⌘⌥1)
- Target Membership > TankOnTheMarker 체크

#### 2. Clean Build 다시
```bash
⌘⇧K
rm -rf ~/Library/Developer/Xcode/DerivedData/TankOnTheMarker-*
```

#### 3. Xcode 재시작
```bash
pkill Xcode
open /Users/yejunpark/Desktop/VisionAnc/TankOnTheMarker/TankOnTheMarker.xcodeproj
```

---

## ✅ 체크리스트

빌드 전:
- [x] Info.plist에 UIApplicationSupportsMultipleScenes 추가됨
- [x] Info.plist에 UISceneConfigurations 추가됨
- [x] NSWorldSensingUsageDescription 있음

빌드 후:
- [ ] ⌘⇧K (Clean Build) 완료
- [ ] ⌘B (Build) 성공
- [ ] ⌘R (Run) 실행

실행 후:
- [ ] 버튼 클릭 시 Immersive Space 열림
- [ ] 에러 메시지 없음
- [ ] 녹색 구체 보임

---

**Info.plist가 수정되었습니다! 다시 빌드하고 실행하세요!** 🚀
