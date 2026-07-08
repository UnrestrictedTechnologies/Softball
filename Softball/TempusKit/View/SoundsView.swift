//
//  SoundsView.swift
//  Softball
//
//  Created by Sean Magrann on 10/5/20.
//  Copyright © 2020 Sean Magrann. All rights reserved.
//

import SwiftUI

struct SoundsView: View {
  @Environment(ProfileViewModel.self) var viewModel
  @Binding var timer: Int
  var body: some View {
    VStack {
      List {
        ForEach(bundleSounds) { sound in
          CustomSoundRowView(timer: $timer, name: sound.name, path: sound.path)
        }
      }
    }
  }
}

struct SoundsView_Previews: PreviewProvider {
  static var previews: some View {
    SoundsView(timer: .constant(1))
  }
}

struct CustomSoundRowView: View {
  @Environment(ProfileViewModel.self) var viewModel
  var audioPlayer: SoundPlayer = .shared
  @Binding var timer: Int
  var name: String
  var path: String
  
  var body: some View {
    ZStack {
      Button("") {
        UserDefaults.standard.setValue(self.path, forKey: "customSoundPath\(timer)")
        UserDefaults.standard.setValue(self.name, forKey: "soundName\(timer)")
        self.audioPlayer.isPlaying ? self.audioPlayer.stopSound() : self.audioPlayer.playSound(self.path)
        switch timer {
        case 1:
          viewModel.timerSound1 = UserDefaults.standard.string(forKey: "soundName1") ?? ""
        case 2:
          viewModel.timerSound2 = UserDefaults.standard.string(forKey: "soundName2") ?? ""
        case 3:
          viewModel.timerSound3 = UserDefaults.standard.string(forKey: "soundName3") ?? ""
        default:
          break
        }
      }
      HStack(alignment: .center, spacing: 10) {
        Image(systemName: audioPlayer.isPlaying ? "stop.circle" : "play.circle")
          .imageScale(.large)
          .padding(.leading)
        Text(name)
          .padding()
      }
    }
  }
}
