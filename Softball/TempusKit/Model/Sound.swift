//
//  File.swift
//  TempusKit
//
//  Created by Sean Magrann on 12/6/24.
//

import Foundation

struct Sound: Decodable, Identifiable {
  
  var id: Int
  var name: String
  var path: String
  var systemSound: Bool
  
  enum CodingKeys: String, CodingKey {
    case id = "id"
    case name = "name"
    case path = "path"
    case systemSound = "systemSound"
    
  }
  
}

let bundleSounds = [
  Sound(id: 1, name: "Alarm Alert", path: "alarm-alert-sound", systemSound: false),
  Sound(id: 2, name: "Alert", path: "alert-sound", systemSound: false),
  Sound(id: 3, name: "Beep Warning", path: "beep-warning", systemSound: false),
  Sound(id: 4, name: "Call Alert", path: "call-alert-strain", systemSound: false),
  Sound(id: 5, name: "Error Sound", path: "error-sound", systemSound: false),
  Sound(id: 6, name: "Notification 1", path: "notification-1", systemSound: false),
  Sound(id: 7, name: "Notification 2", path: "notification-2", systemSound: false),
  Sound(id: 8, name: "Notification 3", path: "notification-3", systemSound: false),
  Sound(id: 9, name: "Red Alert", path: "red-alert-nuclear", systemSound: false),
  Sound(id: 10, name: "Reverby", path: "reverby-notification", systemSound: false),
  Sound(id: 11, name: "Smooth Alert", path: "smooth-notify-alert", systemSound: false),
  Sound(id: 12, name: "Soft Alert", path: "soft-alert", systemSound: false),
  Sound(id: 13, name: "System Alert", path: "system-notification-alert", systemSound: false)
]
