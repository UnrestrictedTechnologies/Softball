//
//  TempusTime.swift
//  TempusKit
//
//  Created by Sean Magrann on 12/6/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.

import Foundation
import SwiftData

@Model class TempusTime {
  var createdAt: Date?
  @Relationship(deleteRule: .nullify) var drill: TempusDrill?
  @Relationship(deleteRule: .nullify) var player: TempusPlayer?
  var time: Double?

  init() { }
}
