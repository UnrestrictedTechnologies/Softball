//
//  TempusDrill.swift
//  TempusKit
//
//  Created by Sean Magrann on 12/6/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.

import Foundation
import SwiftData

@Model class TempusDrill {
  var createdAt: Date?
  var drillName: String?
  @Relationship(deleteRule: .nullify) var player: TempusPlayer?
  @Relationship(deleteRule: .cascade) var times: [TempusTime]?
  
  init() { }
  
  func addToTimes(_ time: TempusTime) {
    times?.append(time)
  }
}
