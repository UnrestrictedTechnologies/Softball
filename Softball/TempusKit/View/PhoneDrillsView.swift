//
//  PhoneDrillsView.swift
//  TempusKit
//
//  Created by Sean Magrann on 3/27/25.
//

import SwiftUI

struct PhoneDrillsView: View {
  @Environment(\.appName) var appName
  @Environment(TimerViewModel.self) var viewModel
  @Binding var selection: Int
  var body: some View {
    GeometryReader { geometry in
      ScrollView(.horizontal, showsIndicators: true) {
        HStack {
          ForEach(0..<appName.drills.count, id: \.self) { index in
            ZStack {
              DrillImageView(drill: appName.drills[index])
              VStack {
                DrillNameView(drill: appName.drills[index])
                DrillDescriptionView(drill: appName.drills[index])
                DrillTimersView(drill: appName.drills[index])
              }
              .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height / 4, alignment: .topLeading)
            }
            .onTapGesture(count: 1, perform: { [self] in
              setupTimers(
                timerCount: appName.drills[index].timerCount,
                value1: appName.drills[index].timerOne,
                value2: appName.drills[index].timerTwo,
                value3: appName.drills[index].timerThree
              )
            })
            .dynamicTypeSize(.medium)
          }
        }
        .scrollTargetLayout() // Configures the outermost layout as a scroll target layout.
      }
    }
    .scrollTargetBehavior(.viewAligned) // The scroll behavior that aligns scroll targets to view-based geometry.
  }

  func setupTimers(timerCount: Int, value1: Double, value2: Double, value3: Double) {
    selection = 3
    viewModel.didSetFromDrills = true
    viewModel.timerCount = timerCount
    viewModel.timer1Value = value1
    viewModel.timer1String = String(value1)
    viewModel.timer2Value = value2
    viewModel.timer2String = String(value2)
    viewModel.timer3Value = value3
    viewModel.timer3String = String(value3)
  }
}

#Preview {
  TabView {
    PhoneDrillsView(selection: .constant(1))
      .environment(\.appName, .softball)
      .environment(TimerViewModel(isPreview: true))
      .preferredColorScheme(.dark)
  }
}
