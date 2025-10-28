import Foundation

// Identifiable 프로토콜을 채택하여 List에서 사용하기 쉽게 만듭니다.
struct DrinkRecord: Identifiable {
    
    // 1. 고유 식별자 (List에서 각 항목을 구분하기 위해 필요)
    // let id: UUID = UUID() // 이렇게 하면 매번 고유한 ID가 생성됩니다.
    let id = UUID() // 위와 동일하며 더 짧은 표현입니다.
    
    // 2. 마신 시간 (기획에서 Date를 사용하기로 했습니다)
    let date: Date
    
    // 3. 마신 양 (기획에서 Int를 사용하기로 했습니다. 예: 250ml)
    let amount: Int
}
