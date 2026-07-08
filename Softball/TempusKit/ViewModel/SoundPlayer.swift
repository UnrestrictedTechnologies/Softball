//
//  SoundPlayer.swift
//  Softball
//
//  Created by Sean Magrann on 10/5/20.
//  Copyright © 2020 Sean Magrann. All rights reserved.
//

import SwiftUI
import AVFoundation
import AudioToolbox

class SoundPlayer: NSObject, AVAudioPlayerDelegate, @unchecked Sendable {
  
  static let shared  = SoundPlayer()
  var isPlaying: Bool = false
  var audioPlayer: AVAudioPlayer?
  let queue = DispatchQueue(label: "audioPlayer", qos: .userInteractive, target: .global())
  
  private override init() {
    super.init()
  }
  
  func playSound(_ path: String) {
    queue.async { [weak self] in
      guard let self, let path = Bundle.main.path(forResource: path, ofType: "caf") else { return }
      do {
        audioPlayer = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
        audioPlayer?.delegate = self
        audioPlayer?.play()
        isPlaying = true
      } catch let playError {
        print(playError.localizedDescription)
      }
    }
  }
  
  func stopSound() {
    audioPlayer?.stop()
    isPlaying = false
  }
  
  func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
    audioPlayer?.stop()
    isPlaying = false
  }
}
