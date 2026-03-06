import SwiftUI

struct ContentView: View {

    @StateObject var gameViewModel = CardGameViewModel()

    var body: some View {

        MainGameView(gameViewModel: gameViewModel)

    }
}

