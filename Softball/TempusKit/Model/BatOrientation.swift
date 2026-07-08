//
//  BatOrientation.swift
//  TempusKit
//
//  Created by Sean Magrann on 12/6/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.

import Foundation

enum BatOrientation: String, Identifiable, CaseIterable {
  case right
  case left
  case switchHitter
  
  var id: String {
    switch self {
      case .left: return "LH"
      case .right: return "RH"
      case .switchHitter: return "SWITCH"
    }
  }
}
