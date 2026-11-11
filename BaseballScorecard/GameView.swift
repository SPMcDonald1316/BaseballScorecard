//
//  GameView.swift
//  BaseballScorecard
//
//  Created by Sean McDonald on 10/5/26.
//

import SwiftUI
import SwiftData

struct GameView: View {
    @Bindable var game: Game
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) var scenePhase
    @Environment(\.modelContext) var modelContext
    @State private var confirmingEnd = false
    @State private var gameInfoActive = false
    @State private var showingHome = false
    var body: some View {
        ZStack {
            if showingHome {
                ScorecardView(
                    team: $game.home,
                    inningCount: game.inningCount
                )
                .transition(.move(edge: .trailing))
            } else {
                ScorecardView(
                    team: $game.away,
                    inningCount: game.inningCount
                )
                .transition(.move(edge: .leading))
            }
        }
        .animation(.easeInOut, value: showingHome)
        .clipped()
        .toolbar {
            ToolbarItem(placement: .principal) {
                Picker("Team", selection: $showingHome) {
                    Text(game.awayName).tag(false)
                    Text(game.homeName).tag(true)
                }
                .pickerStyle(.menu)
            }
            ToolbarItemGroup(placement: .topBarTrailing) {
                Menu("Add", systemImage: "plus") {
                    Button("Add Inning") { game.inningCount += 1 }
                    Button("Add Hitter") {
                        if showingHome {
                            game.home.lineup.append(LineupSlot())
                        } else {
                            game.away.lineup.append(LineupSlot())
                        }
                    }
                    Button("Add Pitcher") {
                        if showingHome {
                            game.home.pitchers.append(PitcherLine())
                        } else {
                            game.away.pitchers.append(PitcherLine())
                        }
                    }
                }
                Button("Game Info") {
                    gameInfoActive = true
                }
                if !game.isCompleted {
                    Button("End Game") {
                        confirmingEnd = true
                    }
                }
            }
        }
        .sheet(isPresented: $gameInfoActive) {
            GameInfoView(game: game)
        }
        .onAppear {
            if !game.hasBeenStarted {
                game.hasBeenStarted = true
                gameInfoActive = true
            }
        }
        .confirmationDialog(
            "End this game?",
            isPresented: $confirmingEnd,
            titleVisibility: .visible
        ) {
            Button("End Game", role: .destructive) {
                game.isCompleted = true
                dismiss()
            }
            Button("Cancel", role: .cancel) { }
        }
        .onChange(of: scenePhase) { _, newPhase in
            if newPhase == .background {
                do {
                    try modelContext.save()
                } catch {
                    print(error.localizedDescription)
                }
            }
        }
    }
}

#Preview {
    GameView(game: Game())
}

