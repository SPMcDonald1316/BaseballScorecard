//
//  PastGamesView.swift
//  BaseballScorecard
//
//  Created by Sean McDonald on 10/26/26.
//

import SwiftUI
import SwiftData

struct PastGamesView: View {
    @Query(sort: \Game.date, order: .reverse) var games: [Game]
    var inProgressGames: [Game] { games.filter { !$0.isCompleted }}
    var completedGames: [Game] { games.filter { $0.isCompleted }}
    var body: some View {
        Group {
            if games.isEmpty {
                ContentUnavailableView("No Past Games", systemImage: "baseball")
            } else {
                List {
                    Section("In Progress") {
                        if inProgressGames.isEmpty {
                            Text("No games currently in progress.")
                        } else {
                            ForEach(inProgressGames) { game in
                                GameRow(game: game)
                            }
                        }
                    }
                    
                    Section("Completed") {
                        if completedGames.isEmpty {
                            Text("No completed games yet.")
                        } else {
                            ForEach(completedGames) { game in
                                GameRow(game: game)
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle("Past Games")
    }
}

#Preview {
    PastGamesView()
}
