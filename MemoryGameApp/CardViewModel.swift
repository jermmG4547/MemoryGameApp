import SwiftUI
import Combine
class CardGameViewModel: ObservableObject {

    @Published var cards: [Card] = []
    @Published var score: Int = 0
    @Published var moves: Int = 0
    @Published var gameOver: Bool = false

    private var firstSelectedCardIndex: Int?

    init() {
        startNewGame()
    }

    func startNewGame() {

        let emojis = ["😀","😂","😍","😎","🥳","🤖","👻","🐶"]

        var newCards: [Card] = []
        var id = 0

        for emoji in emojis {

            newCards.append(Card(id: id, content: emoji))
            id += 1

            newCards.append(Card(id: id, content: emoji))
            id += 1
        }

        cards = newCards.shuffled()

        score = 0
        moves = 0
        gameOver = false
        firstSelectedCardIndex = nil
    }

    func shuffleCards() {
        cards.shuffle()
    }

    func selectCard(_ card: Card) {

        guard let index = cards.firstIndex(where: {$0.id == card.id}) else { return }

        if cards[index].isFaceUp || cards[index].isMatched { return }

        cards[index].isFaceUp = true

        if let firstIndex = firstSelectedCardIndex {

            moves += 1

            if cards[firstIndex].content == cards[index].content {

                cards[firstIndex].isMatched = true
                cards[index].isMatched = true

                score += 2

            } else {

                if score > 0 {
                    score -= 1
                }

                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {

                    self.cards[firstIndex].isFaceUp = false
                    self.cards[index].isFaceUp = false
                }
            }

            firstSelectedCardIndex = nil

        } else {

            for i in cards.indices {
                if !cards[i].isMatched {
                    cards[i].isFaceUp = false
                }
            }

            cards[index].isFaceUp = true
            firstSelectedCardIndex = index
        }

        if cards.allSatisfy({$0.isMatched}) {
            gameOver = true
        }
    }
}
