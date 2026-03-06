import SwiftUI

struct Card: Identifiable {
    
    let id: Int
    var isFaceUp: Bool = false
    var isMatched: Bool = false
    var content: String
    var position: CGFloat = 0
    
}
