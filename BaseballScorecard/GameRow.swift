//
//  GameRow.swift
//  BaseballScorecard
//
//  Created by Sean McDonald on 11/9/26.
//

import SwiftUI

struct GameRow: View {
    let game: Game
    var body: some View {
        NavigationLink {
            GameView(game: game)
        } label: {
            VStack(alignment: .leading) {
                Text("\(game.awayName) at \(game.homeName)")
                    .font(.headline)
                Text(game.date.formatted(date: .abbreviated, time: .omitted))
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    GameRow(game: Game())
}
