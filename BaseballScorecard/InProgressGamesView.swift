//
//  InProgressGamesView.swift
//  BaseballScorecard
//
//  Created by Sean McDonald on 11/9/26.
//

import SwiftUI
import SwiftData

struct InProgressGamesView: View {
    @Query(filter: #Predicate<Game> { $0.isCompleted == false }, sort: \Game.date, order: .reverse) var games: [Game]
    var body: some View {
        Group {
            if games.isEmpty {
                ContentUnavailableView("No games curretly in prgoress", systemImage: "baseball")
            } else {
                List(games) { game in
                    GameRow(game: game)
                }
            }
        }
        .navigationTitle("Games in Progress")
    }
}

#Preview {
    InProgressGamesView()
}
