//
//  SwiftDataPreviews.swift
//  TempusKit
//
//  Created by Sean Magrann on 1/17/25.
//

import SwiftData

@MainActor class SwiftDataPreviews {
  let config = ModelConfiguration(isStoredInMemoryOnly: true)
  let container: ModelContainer
  let team = Team()
  let player1 = Player()
  let player2 = Player()

  init() {
    container = try! ModelContainer(for: TempusPlayer.self, configurations: config)
    team.name = "GA Power"
    team.createdAt = .now
    container.mainContext.insert(team)
    container.mainContext.insert(player1)
    player1.jerseyNumber = "99"
    player1.name = "Hannah Forbes"
    player1.team = team
    container.mainContext.insert(player2)
    player2.jerseyNumber = "2"
    player2.name = "Victoria"
    player2.team = team
    team.addToPlayers(player1)
    team.addToPlayers(player2)
  }
}
