import SwiftUI

struct SettingsView: View {
    
    // MainView와 마찬가지로 공유 데이터 저장소를 가져옵니다.
    @EnvironmentObject var store: WaterDataStore
    
    var body: some View {
        // 임시로 데이터를 잘 가져왔는지 확인하기 위해 목표량을 표시해 봅니다.
        // (나중에 이 부분을 피커 등으로 바꿀 것입니다.)
        Text("나의 목표 섭취량: \(store.targetAmount) ml")
            .font(.title)
    }
}

#Preview {
    // ⚠️ 중요: SettingsView의 미리보기도 마찬가지입니다.
    SettingsView()
        .environmentObject(WaterDataStore()) // 미리보기용 임시 데이터 저장소
}
