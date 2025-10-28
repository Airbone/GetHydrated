# 💧 Get Hydrated (물 마시기 트래커 앱)

본 프로젝트는 SwiftUI의 기본 개념과 데이터 흐름을 학습하기 위한 '일일 물 섭취량 기록 앱'입니다. AI 도구(Gemini)와의 협업을 통해 앱의 기획, 데이터 구조 설계, 그리고 코드 구현을 진행했습니다.

## 🚀 주요 기능

본 앱은 사용자의 건강한 물 마시기 습관을 돕기 위해 다음 5가지 필수 기능을 제공합니다.

1.  **목표 섭취량 설정:** '설정' 탭에서 휠 피커(Wheel Picker)를 이용해 개인의 일일 목표 섭취량을 100ml 단위로 설정할 수 있습니다. (1,000ml ~ 5,000ml)
2.  **물 마신 양 추가:** '홈' 탭에서 250ml, 500ml, 1000ml 버튼을 클릭하여 간편하게 현재 섭취량을 추가할 수 있습니다.
3.  **진행률 시각화:** '홈' 탭 상단에 원형 `ProgressView`를 배치하여, 목표량 대비 현재 섭취량을 시각적으로 명확하게 보여줍니다.
4.  **시간별 기록 리스트:** '홈' 탭 하단에 `List`를 사용하여 물을 마신 시간과 섭취량을 시간순으로 기록하고 보여줍니다.
5.  **일일 초기화 기능:** '설정' 탭의 '일일 기록 초기화' 버튼을 통해 모든 섭취 기록을 삭제하고 새로 시작할 수 있습니다.

## 🛠️ 기술 스택 (Tech Stack)

* **Framework:** SwiftUI
* **Language:** Swift
* **UI Components:**
    * `TabView`: 홈 / 설정 화면 전환
    * `NavigationView`: 화면별 제목 표시
    * `VStack`, `HStack`, `ZStack`: UI 레이아웃 구성
    * `ProgressView` (Circular Style): 진행률 시각화
    * `Button`: 물 추가, 데이터 초기화
    * `Form` & `Picker` (Wheel Style): 목표량 설정
    * `List`: 시간별 기록 표시
* **Data Flow (데이터 관리):**
    * `ObservableObject`: 앱의 모든 데이터를 관리하는 중앙 저장소(`WaterDataStore`)로 활용
    * `@Published`: 데이터 변경 시 UI가 자동으로 업데이트되도록 속성 감시
    * `@StateObject`: 앱의 생명주기 동안 데이터 저장소 인스턴스를 유지
    * `@EnvironmentObject`: 앱 전역에서 동일한 데이터 저장소를 공유

## 📂 프로젝트 구조

코드의 가독성과 유지보수성을 높이기 위해 'View(화면)', 'Model(데이터 구조)', 'ViewModel(데이터 관리 로직)'의 역할을 분리하여 파일을 구성했습니다.

* **`DataModels.swift`**: `DrinkRecord` `struct` (데이터 모델) 정의
* **`WaterDataStore.swift`**: `ObservableObject`를 사용한 앱의 중앙 데이터 저장소. (모든 데이터 변수와 `addWater`, `resetData` 등 로직 포함)
* **`ContentView.swift`**: `TabView`를 설정하고 `WaterDataStore`를 생성(`@StateObject`) 및 주입(`@EnvironmentObject`)하는 앱의 진입점
* **`MainView.swift`**: 홈 화면 UI (그래프, 버튼, 리스트)
* **`SettingsView.swift`**: 설정 화면 UI (피커, 초기화 버튼)

## 📝 개발 환경

* **IDE:** Xcode
* **Language:** Swift 5.x
* **Target OS:** iOS
* **Note:** 본 과제는 macOS 환경 없이도 SwiftUI 코드의 논리성과 구조를 평가하는 것을 목표로 설계되었습니다.