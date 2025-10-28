import SwiftUI

struct ContentView: View {
    
    // 1. @StateObject: WaterDataStore("게시판")의 인스턴스를 앱이 살아있는 동안
    //    유지하기 위해 *여기서 딱 한 번* 생성합니다.
    @StateObject private var store = WaterDataStore()
    
    var body: some View {
        TabView {
            MainView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("홈")
                }
            
            SettingsView()
                .tabItem {
                    Image(systemName: "gearshape.fill")
                    Text("설정")
                }
        }
        // 2. .environmentObject(): 위에서 생성한 'store' 인스턴스를
        //    모든 하위 뷰(MainView, SettingsView)가 공유할 수 있도록
        //    앱의 "환경"에 등록합니다.
        .environmentObject(store)
    }
}

#Preview {
    ContentView()
}
