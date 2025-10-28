import SwiftUI

// 1. "이 객체(게시판)는 관찰 가능합니다"라고 선언합니다.
class WaterDataStore: ObservableObject {
    
    // 2. "@Published": 이 데이터가 바뀌면 구독자(View)에게 "즉시" 알립니다.
    
    // '시간별 기록' 리스트 (DataModels.swift의 DrinkRecord 사용)
    @Published var records: [DrinkRecord] = []
    
    // '목표 섭취량' (기본값으로 2000ml 설정)
    @Published var targetAmount: Int = 2000
    

    // 3. 데이터를 계산하는 로직 (총 섭취량)
    // records 배열이 바뀔 때마다 자동으로 다시 계산됩니다.
    var totalIntake: Int {
        // records 배열의 모든 amount 값을 더합니다.
        records.reduce(0) { $0 + $1.amount }
    }
    
    // --- 데이터를 변경하는 로직(함수) ---
    
    // 4. 물 추가 기능 (MainView에서 호출)
    func addWater(amount: Int) {
        // 새 기록을 만들고
        let newRecord = DrinkRecord(date: Date(), amount: amount)
        // records 배열에 추가합니다.
        // records가 @Published이므로, 이 코드가 실행되면 View가 자동 새로고침됩니다.
        records.append(newRecord)
    }
    
    // 5. 일일 초기화 기능 (SettingsView에서 호출)
    func resetData() {
        // records 배열을 비웁니다.
        // 마찬가지로 @Published이므로 View가 자동 새로고침됩니다.
        records.removeAll()
    }
}
