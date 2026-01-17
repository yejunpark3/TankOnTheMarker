# 빨간 박스 테스트 가이드 🟥

## ✅ 수정 완료!

마커 위에 큰 빨간 박스가 표시되도록 코드를 수정했습니다!

---

## 🎯 이제 보이는 것들

### 1. 고정 위치 오브젝트 (항상 보임)
- 🟢 **녹색 구체**: 정면, 눈높이, 1m 앞
- 🟥 **빨간 박스**: 녹색 구체 오른쪽 (테스트용)

이 두 개는 **항상 보입니다** - 마커 감지와 무관

### 2. 마커 위의 빨간 박스 (마커 감지 후)
- 🟥 **큰 빨간 박스** (30cm): 마커 감지 시 마커 위에 표시
- 빛나는 효과 (emissive)로 눈에 잘 띔
- 마커 15cm 위에 배치

---

## 🚀 테스트 방법

### 1단계: 앱 실행
```
⌘⇧K  (Clean Build)
⌘R   (Run)
```

### 2단계: Immersive Space 열기
"Start Tank Tracking" 버튼 클릭

### 3단계: 고정 오브젝트 확인
즉시 보여야 함:
- ✅ 🟢 녹색 구체 (왼쪽)
- ✅ 🟥 빨간 박스 (오른쪽)

이 두 개가 보이면 RealityView 작동 성공!

### 4단계: 마커 스캔
마커 이미지를 Vision Pro로 보세요:
- 📸 마커를 정면으로 보기
- 📏 적절한 거리 (30cm~1m)
- 💡 밝은 조명

### 5단계: 마커 위 빨간 박스 확인
마커가 감지되면:
- ✅ 마커 위에 **큰 빨간 박스** 나타남 (30cm 크기)
- ✅ 마커를 움직여도 빨간 박스는 원래 위치에 고정됨
- ✅ 마커를 치워도 빨간 박스는 공중에 남아있음

---

## 📊 콘솔 로그 해석

### 앱 시작 시:
```
✅ ContentView appeared
🚀 Opening immersive space...
✅ Immersive space opened successfully
```

### Immersive Space 열림:
```
🎬 ImmersiveView: RealityView make closure started
✅ Debug sphere added at [0, 1.5, -1.0]
🟥 Test RED BOX added at [0.5, 1.5, -1.0]
❌ Failed to load tank model: [에러]  ← 정상 (Tank.usdz 없음)
⚠️ Adding fallback RED BOX instead of tank
✅ BIG RED BOX added (30cm, glowing)
✅ Anchor entity added to scene
```

### ARKit 시작:
```
🚀 ImmersiveView: Starting image tracking...
✅ ARKit authorization granted
✅ Loaded 1 reference images
🔍 ARKit session started - SEARCHING FOR MARKER...
📸 Point your Vision Pro at the marker image!
```

### 마커 감지 시:
```
📡 Anchor update received: event=added
🎯 MARKER DETECTED!
📍 Marker position: x=0.123, y=1.456, z=-0.789
⚓ Creating WorldAnchor at marker position...
⚓ Adding WorldAnchor to provider...
✅ WorldAnchor created successfully!
📍 Position: x=0.123, y=1.456, z=-0.789
🟥 RED BOX should now be visible at marker location!
🛑 Stopping image tracking...
✅ RED BOX should now appear at marker location!
🎉 Image tracking stopped. Object anchored to world position.
⏸️ Exited anchor monitoring loop
```

### RealityView update (박스 위치 업데이트):
```
🔄 RED BOX position updated to: x=0.123, y=1.456, z=-0.789
```

---

## 🔍 문제 진단

### 문제 1: 녹색 구체/빨간 박스(고정)가 안 보임
**원인**: RealityView가 초기화되지 않음

**해결**:
1. 콘솔에서 "✅ Debug sphere added" 확인
2. 주변을 둘러보기 (정면 1m 앞)
3. 고개를 상하좌우로 천천히 돌리기

### 문제 2: 마커 스캔이 안 됨
**콘솔 확인**:
- "🔍 ARKit session started"가 보이나요? → ARKit 시작됨
- "📡 Anchor update received"가 안 보이나요? → 마커 인식 안 됨

**해결**:
1. 마커 이미지 확인:
   - `/Users/yejunpark/Desktop/VisionAnc/marker.png`
   - 프린트해서 사용 (20cm 크기)
   - 또는 화면에 크게 표시

2. 스캔 조건:
   - 밝은 조명
   - 평평한 표면
   - 마커를 정면으로 보기
   - 30cm~1m 거리

3. marker.png 확인:
   ```bash
   ls -lh "/Users/yejunpark/Desktop/VisionAnc/TankOnTheMarker/TankOnTheMarker/Assets.xcassets/AR Resources.arresourcegroup/marker.arreferenceimage/marker.png"
   ```

### 문제 3: 마커는 감지되는데 박스가 안 보임
**콘솔 확인**:
- "🎯 MARKER DETECTED!" 보임
- "✅ WorldAnchor created successfully!" 보임
- "🔄 RED BOX position updated" 보임

**위치 확인**:
- 콘솔에 표시된 좌표 확인
- 그 위치로 이동해서 찾기
- 박스가 바닥이나 멀리 있을 수 있음

**해결**:
- 마커를 Vision Pro 앞 1m 정도에 두고 스캔
- 박스는 마커 위 15cm에 생성됨

---

## 🎨 수정된 내용

### ImmersiveView.swift
1. **테스트용 빨간 박스 추가** (고정 위치):
   - 크기: 30cm
   - 위치: 녹색 구체 오른쪽
   - Emissive 재질로 빛남

2. **마커용 빨간 박스 개선**:
   - 크기: 10cm → **30cm** (3배 크게!)
   - 높이: 5cm → **15cm** (3배 높게)
   - Emissive 강도: 1.0 (최대 밝기)
   - 밝은 빨간색으로 빛남

3. **상세 로그 추가**:
   - 각 단계별 이모지 로그
   - 위치 좌표 출력
   - update 시마다 위치 로그

### ImageTrackingManager.swift
1. **마커 감지 로그 개선**:
   - "🔍 SEARCHING FOR MARKER..."
   - "📡 Anchor update received"
   - "🎯 MARKER DETECTED!"
   - 위치 좌표 출력

### WorldAnchorManager.swift
1. **WorldAnchor 생성 로그 개선**:
   - "⚓ Adding WorldAnchor"
   - "✅ WorldAnchor created"
   - "🟥 RED BOX should now be visible"
   - 위치 좌표 출력

---

## 📋 체크리스트

### 빌드 전:
- [ ] ⌘⇧K (Clean Build)
- [ ] ⌘R (Run)

### 실행 후:
- [ ] WindowGroup 보임 (버튼)
- [ ] Immersive Space 열림
- [ ] 🟢 녹색 구체 보임
- [ ] 🟥 빨간 박스 보임 (고정, 오른쪽)

### 마커 스캔:
- [ ] 마커 이미지 준비 (프린트 또는 화면)
- [ ] 마커를 Vision Pro로 보기
- [ ] 콘솔: "🎯 MARKER DETECTED!"
- [ ] 콘솔: "✅ WorldAnchor created"

### 마커 감지 후:
- [ ] 마커 위에 🟥 **큰 빨간 박스** 나타남
- [ ] 콘솔: "🔄 RED BOX position updated"
- [ ] 마커를 움직여도 박스는 고정 위치에 유지

---

## 💡 팁

1. **고정 빨간 박스가 보이면**: RealityView 성공, 마커만 스캔하면 됨
2. **"📡 Anchor update received" 로그**: 마커 감지 진행 중
3. **위치 좌표 확인**: 박스가 어디에 생성되었는지 알 수 있음
4. **마커를 가까이**: 30cm~50cm 거리에서 스캔이 잘 됨
5. **밝은 조명**: 어두우면 마커 인식 어려움

---

## 🆘 여전히 안 보이면?

콘솔 로그 전체를 복사해서 확인하세요:
1. Xcode → Console 창
2. 전체 로그 복사
3. "🎯 MARKER DETECTED!" 검색
4. "✅ WorldAnchor created" 검색
5. "🔄 RED BOX position updated" 검색

---

**이제 다시 빌드하고 테스트하세요!** 🚀

마커를 스캔하면 큰 빨간 박스가 마커 위에 나타날 것입니다! 🟥
