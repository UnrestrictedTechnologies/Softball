//
//  TabletDrillsView.swift
//  TempusKit
//
//  Created by Sean Magrann on 3/27/25.
//

import SwiftUI

struct TabletDrillsView: View {
  @Environment(\.appName) var appName
  @Environment(TimerViewModel.self) var viewModel
  @Binding var selection: Int
  var body: some View {
    GeometryReader { geometry in
      ScrollView(.horizontal, showsIndicators: true) {
        HStack(alignment: .firstTextBaseline, spacing: 40) {
          ForEach(0..<appName.drills.count, id: \.self) { index in
            ZStack {
              Image(appName.drills[index].image)
                .clipShape(.rect(cornerRadius: 20))
                .frame(maxHeight: geometry.size.height - 20)
              LinearGradient(colors: [Color.black, .clear], startPoint: .bottom, endPoint: .top)
                .padding(.trailing, -20)
                .ignoresSafeArea()
            }
            .overlay {
              VStack {
                Spacer()
                DrillNameView(drill: appName.drills[index])
                VStack {
                  DrillDescriptionView(drill: appName.drills[index])
                  Spacer()
                }
                .frame(height: 300)
                DrillTimersView(drill: appName.drills[index])
              }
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
      }
    }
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
    TabletDrillsView(selection: .constant(1))
      .environment(\.appName, .softball)
      .environment(TimerViewModel(isPreview: true))
      .preferredColorScheme(.dark)
  }
}
