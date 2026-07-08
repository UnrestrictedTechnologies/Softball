//
//  Stopwatch.swift
//  Softball
//
//  Created by Sean Magrann on 1/28/22.
//  Copyright © 2022 Sean Magrann. All rights reserved.
//

import Observation
import SwiftUI

enum StopwatchMode {
  case running
  case stopped
}

struct LapTime: Identifiable, Equatable {
  var id = UUID()
  var lap: Double
  var bases: String
}

@Observable class StopwatchViewModel: @unchecked Sendable {
  static let shared = StopwatchViewModel()
  var counter: Double = 0.0
  var timer = Timer()
  var stopwatchTime: String = "0.00s"
  var mode: StopwatchMode = .stopped
  var lapTimes: [LapTime] = []
  var buttonLabels: [String] = ["H → 1", "H → 2", "H → 3", "H → 4", ""]
  var startButtonText: String {
    mode == .stopped ? "START" : lapTimes.isEmpty ? buttonLabels[0] : buttonLabels[lapTimes.count]
  }
  var stopButtonText: String {
    lapTimes.isEmpty ? "STOP" : mode == .running ? "STOP" : "RESET"
  }
  var lapTime: LapTime {
    LapTime(lap: counter, bases: lapTimes.isEmpty ? buttonLabels[0] : buttonLabels[lapTimes.count])
  }
  
  func startTimer() {
    mode = .running
    timer = Timer.scheduledTimer(withTimeInterval: 0.01, repeats: true, block: { timer in
      self.counter += 0.01
      self.stopwatchTime = String(format: "%0.2f", self.counter) + "s"
      if self.lapTimes.count == 4 {
        self.stopTimer()
      }
    })
  }
  
  func stopTimer() {
    timer.invalidate()
    counter = 0.0
    stopwatchTime = String(format: "%0.2f", self.counter) + "s"
    mode = .stopped
  }
  
  func reset() {
    lapTimes.removeAll()
  }
  
  func pauseTimer() {
    timer.invalidate()
  }
}

struct StopwatchView: View {
  @State private var model = StopwatchViewModel.shared
  @Binding var lapTimes: [LapTime]
  var body: some View {
    Section {
      VStack {
        Text(model.stopwatchTime)
          .font(.custom("HelveticaNeue-thin", size: 40))
          .padding()
        HStack {
          RoundedRectangle(cornerRadius: 4)
            .frame(maxWidth: .infinity, minHeight: 44, maxHeight: 44)
            .foregroundStyle(.green)
            .overlay(
              Text(model.startButtonText)
                .font(.custom("HelveticaNeue-thin", size: 24))
                .bold()
                .foregroundStyle(.white)
                .dynamicTypeSize(.medium)
            )
            .compositingGroup()
            .shadow(radius: 5)
            .onTapGesture {
              switch model.mode {
                case .stopped: model.startTimer()
                case .running: model.lapTimes.append(model.lapTime)
              }
            }
            .padding(.bottom)
          RoundedRectangle(cornerRadius: 4)
            .frame(maxWidth: .infinity, minHeight: 44, maxHeight: 44)
            .foregroundStyle(.red)
            .overlay(
              Text(model.stopButtonText)
                .font(.custom("HelveticaNeue-thin", size: 24))
                .bold()
                .foregroundStyle(.white)
                .dynamicTypeSize(.medium)
            )
            .compositingGroup()
            .shadow(radius: 5)
            .onTapGesture {
              switch model.mode {
                case .stopped: model.reset()
                case .running: model.stopTimer()
              }
            }
            .padding(.bottom)
        }
      }
    } header: {
      Text("stopwatch")
    }
    Section(content: {
      List(model.lapTimes) { lap in
        HStack {
          Text(String(format: "%0.2f", lap.lap) + "s")
            .font(.custom("HelveticaNeue-thin", size: 20))
          Spacer()
          Text(lap.bases)
            .font(.custom("HelveticaNeue-thin", size: 20))
            .bold()
        }
      }
    }, header: {
      Text("clocked times")
    })

    
    .onChange(of: model.lapTimes) { _, newValue in
      lapTimes = newValue
    }
  }
}

struct StopwatchView_Previews: PreviewProvider {
  static var previews: some View {
    Form {
      StopwatchView(lapTimes: .constant([]))
    }
  }
}
