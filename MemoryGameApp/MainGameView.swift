import SwiftUI

struct MainGameView: View {

    @ObservedObject var gameViewModel: CardGameViewModel

    var body: some View {

        GeometryReader { geometry in

            let isLandscape = geometry.size.width > geometry.size.height

            ZStack {

                Color.blue.opacity(0.3)
                    .ignoresSafeArea()

                if isLandscape {

                    HStack {

                        cardGrid
                        ControlPanel(viewModel: gameViewModel)
                            .frame(width: 200)
                    }

                } else {

                    VStack {

                        cardGrid
                        ControlPanel(viewModel: gameViewModel)
                    }
                }
            }
        }
    }

    var cardGrid: some View {

        let columns = [
            GridItem(.adaptive(minimum: 80))
        ]

        return LazyVGrid(columns: columns) {

            ForEach(gameViewModel.cards) { card in

                CardView(viewModel: gameViewModel, card: card)
                    .aspectRatio(2/3, contentMode: .fit)
                    .padding(4)
            }
        }
        .padding()
    }
}
