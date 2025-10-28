import SwiftUI

struct MainView: View {
    
    // ContentView로부터 공유 데이터 저장소(store)를 받습니다.
    @EnvironmentObject var store: WaterDataStore
    
    // --- Body (화면의 실제 UI) ---
    var body: some View {
        // 1. NavigationView: 화면 상단에 "Get Hydrated" 제목을 추가합니다.
        NavigationView {
            // 2. VStack: UI 요소들을 세로(수직)로 쌓습니다.
            VStack(spacing: 20) {
                
                // --- 1. 진행률 원형 그래프 ---
                // ZStack: 겹쳐서 쌓기 (그래프 위에 텍스트를 올리기 위해)
                ZStack {
                    // 원형 ProgressView 생성
                    ProgressView(value: Double(store.totalIntake), total: Double(store.targetAmount))
                        .progressViewStyle(.circular) // 원형 스타일 적용
                        .scaleEffect(2.0) // 크기를 2배로 키움
                        .padding(40) // ZStack 안에서 여백
                    
                    // 현재 섭취량 텍스트 (그래프 중앙에 표시)
                    Text("\(store.totalIntake) ml")
                        .font(.title2)
                        .bold()
                }
                .padding(.bottom, 20) // 그래프 아래쪽에 여백 추가
                
                // --- 2. 물 추가 버튼 ---
                // HStack: 버튼들을 가로(수평)로 배치합니다.
                Text("물 마시기 💧").font(.headline)
                HStack(spacing: 20) {
                    // 250ml 버튼
                    Button("250ml") {
                        store.addWater(amount: 250) // 클릭 시 store의 함수 호출
                    }
                    .buttonStyle(.borderedProminent) // 파란색 버튼 스타일
                    
                    // 500ml 버튼
                    Button("500ml") {
                        store.addWater(amount: 500)
                    }
                    .buttonStyle(.borderedProminent)
                    
                    // 1000ml 버튼
                    Button("1000ml") {
                        store.addWater(amount: 1000)
                    }
                    .buttonStyle(.borderedProminent)
                }
                
                // --- 3. 시간별 기록 리스트 ---
                // 'List'를 사용하여 store.records 배열의 모든 항목을 보여줍니다.
                List(store.records) { record in
                    // HStack을 사용해 아이콘과 텍스트를 가로로 배치
                    HStack {
                        Image(systemName: "drop.fill") // 물방울 아이콘
                            .foregroundColor(.blue)
                        
                        Text("\(record.amount) ml")
                        
                        Spacer() // 중간에 공간을 밀어넣음
                        
                        // DateFormatter를 사용해 시간을 "오후 9:19" 형식으로 표시
                        Text(record.date, style: .time)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                .listStyle(.plain) // 리스트 기본 스타일
                // List 상단에 "오늘의 기록" 제목 추가
                .navigationTitle("Get Hydrated")
                
            } // End of VStack
            .padding(.horizontal) // 좌우 여백
            
        } // End of NavigationView
    }
}

// --- 미리보기 (Preview) ---
#Preview {
    MainView()
        // ⚠️ 중요: 미리보기에서도 store를 등록해줘야 합니다.
        .environmentObject(WaterDataStore())
}
