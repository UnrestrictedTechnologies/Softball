//
//  DrillsView.swift
//  Softball
//
//  Created by Sean Magrann on 9/20/20.
//  Copyright © 2020 Sean Magrann. All rights reserved.

import SwiftUI

struct DrillsView: View {
  @Environment(\.appName) var appName
  @Environment(TimerViewModel.self) var viewModel
  @Binding var selection: Int

  init(selection: Binding<Int>) {
    _selection = selection
  }
  
  var body: some View {
    NavigationStack {
      Group {
        if UIDevice.current.userInterfaceIdiom == .pad {
          TabletDrillsView(selection: $selection)
        } else if UIDevice.current.userInterfaceIdiom == .phone {
          PhoneDrillsView(selection: $selection)
        }
      }
      .navigationBarTitle("Drills")
    }
  }
  
  func setupTimers(timerCount: Int, value1: Double, value2: Double, value3: Double) {
    self.selection = 3
    viewModel.timerCount = timerCount
    viewModel.timer1Value = value1
    viewModel.timer1String = String(value1)
    viewModel.timer2Value = value2
    viewModel.timer2String = String(value2)
    viewModel.timer3Value = value3
    viewModel.timer3String = String(value3)
  }
}

#Preview("Softball") {
  TabView {
    DrillsView(selection: .constant(1))
      .environment(\.appName, .softball)
      .environment(TimerViewModel(isPreview: true))
      .preferredColorScheme(.dark)
  }
}

#Preview("Baseball") {
  TabView {
    DrillsView(selection: .constant(1))
      .environment(\.appName, .baseball)
      .environment(TimerViewModel(isPreview: true))
      .preferredColorScheme(.dark)
  }
}
