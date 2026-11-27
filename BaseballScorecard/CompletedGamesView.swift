//
//  PastGamesView.swift
//  BaseballScorecard
//
//  Created by Sean McDonald on 10/26/26.
//

import SwiftUI
import SwiftData

struct CompletedGamesView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(filter: #Predicate<Game> { $0.isCompleted }, sort: \Game.date, order: .reverse) var games: [Game]
    var body: some View {
        Group {
            if games.isEmpty {
                ContentUnavailableView("No Completed Games", systemImage: "baseball")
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
        .navigationTitle("Completed Games")
    }
}

#Preview {
    CompletedGamesView()
}
