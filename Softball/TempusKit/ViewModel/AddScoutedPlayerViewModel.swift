//
//  AddScoutedPlayerViewModel.swift
//  Softball
//
//  Created by Sean Magrann on 1/25/22.
//  Copyright © 2022 Sean Magrann. All rights reserved.
//

import Observation
import SwiftData
import SwiftUI
import UIKit

@Observable class AddScoutedPlayerViewModel {
  var name: String = ""
  var battingOrientation: BatOrientation = .right
  var jerseyNumber: String = ""
  var team: Team?
  var showAlert: Bool = false
  var alertMessage: String?
  var clockedTimes: [String: Double] = [:]
  var lapTimes: [LapTime] = []
  var player: Player? {
    didSet {
      guard let player else { return }
      name = player.name ?? ""
      jerseyNumber = player.jerseyNumber ?? ""
      switch player.battingOrientation {
      case "LH": battingOrientation = .left
      case "RH": battingOrientation = .right
      case "SWITCH": battingOrientation = .switchHitter
      default: self.battingOrientation = .right
      }
    }
  }
  
  init() { }
  
  /// Method to save a newly added competitor that is being scouted.
  /// - Parameter modelContext: The `ModelContext` from the environment.
  func savePlayer(_ modelContext: ModelContext) {
    let newPlayer = Player()
    newPlayer.competitor = true
    newPlayer.name = name
    newPlayer.battingOrientation = battingOrientation.id
    newPlayer.jerseyNumber = jerseyNumber
    newPlayer.createdAt = Date()
    newPlayer.team = team
    modelContext.insert(newPlayer)
    team?.addToPlayers(newPlayer)
    if !lapTimes.isEmpty {
      for lapTime in lapTimes {
        let drill = Drill()
        let time = Time()
        drill.createdAt = Date()
        drill.drillName = lapTime.bases
        drill.player = newPlayer
        modelContext.insert(drill)
        time.time = lapTime.lap
        time.createdAt = Date()
        time.drill = drill
        time.player = newPlayer
        modelContext.insert(time)
        drill.addToTimes(time)
        newPlayer.addToDrills(drill)
        newPlayer.addToTimes(time)
      }
    }
    guard modelContext.hasChanges else { return }
    do {
      try modelContext.save()
    } catch {
      print(error)
    }
  }
  
  /// Method to update an existing competitor.
  /// - Parameter modelContext: The `ModelContext` from the environment.
  func updatePlayer(_ modelContext: ModelContext) {
    guard let player else { return }
    player.name = name
    player.jerseyNumber = jerseyNumber
    player.battingOrientation = battingOrientation.id
    if !lapTimes.isEmpty {
      for lapTime in lapTimes {
        let drill = Drill()
        let time = Time()
        drill.createdAt = Date()
        drill.drillName = lapTime.bases
        drill.player = player
        modelContext.insert(drill)
        time.time = lapTime.lap
        time.createdAt = Date()
        time.drill = drill
        time.player = player
        modelContext.insert(time)
        drill.addToTimes(time)
        player.addToDrills(drill)
        player.addToTimes(time)
      }
    }
    guard modelContext.hasChanges else { return }
    do {
      try modelContext.save()
    } catch {
      print(error)
    }
  }
}
