# 빠른 테스트 가이드

## 어두운 화면 문제 해결 - 5분 체크리스트

### ✅ 즉시 확인할 사항

#### 1단계: 앱이 실행되는가? (10초)
앱을 실행하면:
- **보여야 함:** 🎮 이모지와 "Tank On The Marker" 제목
- **보여야 함:** 파란색 "Start Tank Tracking" 버튼

❌ **안 보이면:**
- Xcode에서 Clean Build (⌘⇧K)
- 다시 빌드 및 실행 (⌘R)

#### 2단계: 버튼이 작동하는가? (10초)
"Start Tank Tracking" 버튼을 누르면:
- **버튼 텍스트:** "Exit MR Experience"로 변경
- **화면:** 상태 표시가 나타남 ("🔍 Searching for marker...")

❌ **변화 없으면:**
- Vision Pro 설정 → Privacy & Security → World Sensing 권한 확인
- 앱 재실행

#### 3단계: 녹색 구체가 보이는가? (30초)
버튼을 누른 후:
- **보여야 함:** 앞쪽 1미터에 녹색 구체 🟢
- **위치:** 정면, 눈높이

❌ **안 보이면:**
- 고개를 천천히 상하좌우로 돌리기
- 구체를 찾을 때까지 주위를 둘러보기
- 뒤로 한 걸음 물러서기

✅ **구체가 보이면:**
- **성공!** RealityView가 정상 작동하는 것입니다
- 나머지는 마커와 모델 문제입니다

---

## 녹색 구체를 찾았다면

### 다음 단계들:

#### A. marker.png 추가 (필수)
```
TankOnTheMarker/Assets.xcassets/
  └── AR Resources.arresourcegroup/
      └── marker.arreferenceimage/
          └── marker.png  ← 여기에 추가
```

**요구사항:**
- 고대비 이미지 (흑백 추천)
- 1024x1024px 이상
- 비대칭 패턴

**없으면 어떻게 되나요?**
- 상태가 "🔍 Searching..."에서 멈춤
- 하지만 녹색 구체는 여전히 보임

#### B. Tank.usdz 추가 (선택)
```
Packages/RealityKitContent/Sources/RealityKitContent/
  └── RealityKitContent.rkassets/
      └── Tank.usdz  ← 여기에 추가
```

**없으면 어떻게 되나요?**
- 마커 감지 후 **빨간색 큐브**가 대신 표시됨
- 정상 작동하는 것입니다 (모델만 다름)

---

## 문제별 빠른 해결

### 🔴 문제 1: 아무것도 안 보임
```
해결: Xcode → Product → Clean Build Folder (⌘⇧K)
      다시 실행 (⌘R)
```

### 🔴 문제 2: 버튼을 눌러도 변화 없음
```
해결: Vision Pro → Settings → Privacy & Security
      → World Sensing 권한 확인
```

### 🔴 문제 3: 녹색 구체가 안 보임
```
해결: 1. 주위를 천천히 둘러보기 (위, 아래, 좌, 우)
      2. 정면에서 1미터 앞을 확인
      3. 그래도 안 보이면 DEBUGGING_GUIDE.md 참조
```

### 🟢 문제 4: 녹색 구체는 보이지만 Tank가 안 보임
```
해결: Tank.usdz 파일을 추가하면 됨
      또는 빨간색 큐브를 찾아보세요 (마커 감지 후)
```

---

## 콘솔 로그 확인 (선택사항)

Xcode 콘솔에서 다음 로그를 확인:

### 정상 시작:
```
✅ ContentView appeared
🚀 Opening immersive space...
✅ Immersive space opened successfully
🎬 ImmersiveView: RealityView make closure started
✅ Debug sphere added at [0, 1.5, -1.0]
```

### 이 로그가 보이면:
- ✅ 앱이 정상적으로 실행됨
- ✅ Immersive Space가 열림
- ✅ 녹색 구체가 추가됨 (찾아보세요!)

### 이 로그가 안 보이면:
- ❌ 권한 문제 또는 빌드 문제
- → DEBUGGING_GUIDE.md 참조

---

## 성공 기준

### 최소 성공 (녹색 구체만):
- [x] ContentView가 보임
- [x] 버튼이 작동함
- [x] 녹색 구체가 보임

→ **성공!** RealityView가 작동합니다

### 완전 성공 (전체 기능):
- [x] 녹색 구체가 보임
- [x] marker.png 추가됨
- [x] 마커를 비추면 "✅ Marker Found!" 표시
- [x] 마커 위치에 Tank (또는 빨간색 큐브) 표시

→ **완벽!** 모든 기능이 작동합니다

---

## 다음 단계

### 1️⃣ 녹색 구체가 안 보이는 경우
→ **DEBUGGING_GUIDE.md** 참조 (상세 해결 방법)

### 2️⃣ 녹색 구체는 보이는 경우
→ **README.md** 참조 (마커 이미지 및 모델 추가)

### 3️⃣ 모든 것이 작동하는 경우
→ 축하합니다! 🎉 Tank를 마커에 배치해보세요

---

**팁:** 녹색 구체가 보이면 90% 성공한 것입니다. 나머지는 에셋 추가만 하면 됩니다!
