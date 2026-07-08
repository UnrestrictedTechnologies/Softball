//
//  TempusTeam.swift
//  TempusKit
//
//  Created by Sean Magrann on 12/6/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.

import Foundation
import SwiftData

@Model class TempusTeam {
  var createdAt: Date?
  var name: String?
  @Relationship(deleteRule: .cascade, inverse: \TempusPlayer.team) var players: [TempusPlayer]?

  init() { }
  
  func addToPlayers(_ player: TempusPlayer) {
    players?.append(player)
  }
}
