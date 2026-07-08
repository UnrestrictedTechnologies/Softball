//
//  TempusPlayer.swift
//  TempusKit
//
//  Created by Sean Magrann on 12/6/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.

import Foundation
import SwiftData

@Model class TempusPlayer {
  var battingOrientation: String?
  var competitor: Bool?
  var createdAt: Date?
  @Relationship(deleteRule: .cascade, inverse: \TempusDrill.player) var drills: [TempusDrill]?
  @Attribute(.externalStorage) var image: Data?
  var jerseyNumber: String?
  var name: String?
  @Relationship(deleteRule: .nullify) var team: TempusTeam?
  @Relationship(deleteRule: .cascade, inverse: \TempusTime.player) var times: [TempusTime]?

  init() { }
  
  func addToTimes(_ time: TempusTime) {
    times?.append(time)
  }
  
  func addToDrills(_ drill: TempusDrill) {
    drills?.append(drill)
  }
}
