//
//  TimerViewModel.swift
//  Softball
//
//  Created by Sean Magrann on 11/26/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.
//

import Foundation
import Observation

@Observable class TimerViewModel: @unchecked Sendable {
  
  init() { }
  
  init(isPreview: Bool) {
    timer1String = "1.6"
    timer1Value = 1.6
    timer2String = "2.3"
    timer2Value = 2.3
    timer3String = "1.8"
    timer3Value = 1.8
  }
  
  // MARK: - Properties
  var timerCount: Int = 1

  @ObservationIgnored private var timer1: Timer?
  @ObservationIgnored private var timer2: Timer?
  @ObservationIgnored private var timer3: Timer?

  var didSetFromDrills: Bool = false

  /// Provides the `Binding<String>` for the text parameter in a SwiftUi TextField.
  ///
  /// When the property observer (`didSet`) triggers, the `timer1Value` gets updated.
  var timer1String: String = "" {
    didSet {
      guard let value = Double(timer1String) else { return }
      timer1Value = value
    }
  }
  /// Provides a static value to be used as the divisor for our semi-circle progress view.
  ///
  /// When the property observer (`didSet`) triggers, the `timer1Counter` gets updated.
   var timer1Value: TimeInterval = 0.0 {
    didSet {
      timer1Counter = timer1Value
    }
  }
  /// Provides the current timer counter to update the `Text` in the TimerView.
  private(set) var timer1Counter: TimeInterval = 0.0
  /// Provides the `Binding<String>` for the text parameter in a SwiftUi TextField.
  ///
  /// When the property observer (`didSet`) triggers, the `timer2Value` gets updated.
  var timer2String: String = "" {
    didSet {
      guard let value = Double(timer2String) else { return }
      timer2Value = value
    }
  }
  /// Provides a static value to be used as the divisor for our semi-circle progress view.
  ///
  /// When the property observer (`didSet`) triggers, the `timer2Counter` gets updated.
  var timer2Value: TimeInterval = 0.0 {
    didSet {
      timer2Counter = timer2Value
    }
  }
  /// Provides the current timer counter to update the `Text` in the TimerView.
  private(set) var timer2Counter: TimeInterval = 0.0
  /// Provides the `Binding<String>` for the text parameter in a SwiftUi TextField.
  ///
  /// When the property observer (`didSet`) triggers, the `timer3Value` gets updated.
  var timer3String: String = "" {
    didSet {
      guard let value = Double(timer3String) else { return }
      timer3Value = value
    }
  }
  /// Provides a static value to be used as the divisor for our semi-circle progress view.
  ///
  /// When the property observer (`didSet`) triggers, the `timer3Counter` gets updated.
  var timer3Value: TimeInterval = 0.0 {
    didSet {
      timer3Counter = timer3Value
    }
  }
  /// Provides the current timer counter to update the `Text` in the TimerView.
  private(set) var timer3Counter: TimeInterval = 0.0
  private(set) var aTimerIsRunning: Bool = false
  
  /// The method that starts the timer(s) in the `TimerView` when the "START" button is tapped.
  func startTimers() {
    // start timer1
    aTimerIsRunning = true
    timer1?.invalidate()
    timer1 = Timer.scheduledTimer(withTimeInterval: 0.01, repeats: true) { [weak self] _ in
      guard let self else { return }
      if timer1Counter < 0.01 {
        timer1?.invalidate()
        timer1Counter = 0.0
        SoundPlayer.shared.playSound(UserDefaults.standard.string(forKey: "customSoundPath1") ?? "")
        guard timerCount >= 2 else {
          // if the timerCount == 1, reset the timer1Counter
          DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.timer1Counter = self.timer1Value
            self.aTimerIsRunning = false
          }
          return
        }
        // start timer2 only if timerCount >= 2 and timer1 is done
        timer2?.invalidate()
        timer2 = Timer.scheduledTimer(withTimeInterval: 0.01, repeats: true) { _ in
          if self.timer2Counter < 0.01 {
            self.timer2?.invalidate()
            self.timer2Counter = 0.0
            SoundPlayer.shared.playSound(UserDefaults.standard.string(forKey: "customSoundPath2") ?? "")
            guard self.timerCount == 3 else {
              // if the timerCount == 2, reset both the timer1Counter and timer2Counter
              DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                self.timer1Counter = self.timer1Value
                self.timer2Counter = self.timer2Value
                self.aTimerIsRunning = false
              }
              return
            }
            // start timer3 only if timerCount == 3 and timer2 is done
            self.timer3?.invalidate()
            self.timer3 = Timer.scheduledTimer(withTimeInterval: 0.01, repeats: true) { _ in
              if self.timer3Counter < 0.01 {
                self.timer3?.invalidate()
                self.timer3Counter = 0.0
                SoundPlayer.shared.playSound(UserDefaults.standard.string(forKey: "customSoundPath3") ?? "")
                // reset all three counters
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                  self.timer1Counter = self.timer1Value
                  self.timer2Counter = self.timer2Value
                  self.timer3Counter = self.timer3Value
                  self.aTimerIsRunning = false
                }
              } else {
                self.timer3Counter -= 0.01
              }
            }
          } else {
            self.timer2Counter -= 0.01
          }
        }
      } else {
        timer1Counter -= 0.01
      }
    }
  }
}
