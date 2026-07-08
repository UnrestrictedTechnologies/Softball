//
//  ProfileViewModel.swift
//  Softball
//
//  Created by Sean Magrann on 10/5/20.
//  Copyright © 2020 Sean Magrann. All rights reserved.
//

import Foundation
import StoreKit

@MainActor
@Observable
final class ProfileViewModel {

  var timerSound1 = ""
  var timerSound2 = ""
  var timerSound3 = ""

  func getTimerSound1() {
    if let sound = UserDefaults.standard.string(forKey: "soundName1") {
      timerSound1 = sound
    }
  }
  
  func getTimerSound2() {
    if let sound = UserDefaults.standard.string(forKey: "soundName2") {
      timerSound2 = sound
    }
  }
  
  func getTimerSound3() {
    if let sound = UserDefaults.standard.string(forKey: "soundName3") {
      timerSound3 = sound
    }
  }
}
