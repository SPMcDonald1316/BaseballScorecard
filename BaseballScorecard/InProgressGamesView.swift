//
//  InProgressGamesView.swift
//  BaseballScorecard
//
//  Created by Sean McDonald on 11/9/26.
//

import SwiftUI
import SwiftData

struct InProgressGamesView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(filter: #Predicate<Game> { $0.isCompleted == false }, sort: \Game.date, order: .reverse) var games: [Game]
    var body: some View {
        Group {
            if games.isEmpty {
                ContentUnavailableView("No games curretly in prgoress", systemImage: "baseball")
            } else {
                List {
                    ForEach(games) { game in
                        GameRow(game: game)
                    }
                    .onDelete { offsets in
                        for index in offsets {
                            modelContext.delete(games[index])
                        }
                    }
                }
            }
        }
        .navigationTitle("Games in Progress")
    }
}

#Preview {
    InProgressGamesView()
}
