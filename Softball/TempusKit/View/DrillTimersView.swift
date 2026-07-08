//
//  DrillTimersView.swift
//  TempusKit
//
//  Created by Sean Magrann on 12/6/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.

import SwiftUI

struct DrillTimersView: View {
  var drill: AppDrillModel
  var body: some View {
    HStack {
      Text(drill.timerCount == 1 ? "\(drill.timerCount) x Timer:" : "\(drill.timerCount) x Timers:")
        .bold()
        .foregroundStyle(.white)
        .font(.title)
      Text(drill.timerCount == 1 ? "\(String(format: "%0.02f", drill.timerOne))s" : drill.timerCount == 2 ? "\(String(format: "%0.02f", drill.timerOne))s / \(String(format: "%0.02f", drill.timerTwo))s" : "\(String(format: "%0.02f", drill.timerOne))s / \(String(format: "%0.02f", drill.timerTwo))s / \(String(format: "%0.02f", drill.timerThree))s")
        .font(.title)
        .bold()
        .foregroundStyle(.red)
      Spacer()
    }
    .padding()
    .dynamicTypeSize(.medium)
  }
}


#Preview {
  let drill: AppDrillModel = .init(
    name: "Elite Speed",
    description: "A simple but incredibly effective at pushing the pace and developing a mental clock for elite baserunners and slappers.",
    timerCount: 1,
    timerOne: 2.65,
    timerTwo: 0,
    timerThree: 0,
    timerImage: "elite-speed",
    image: "softball1"
  )
  VStack(spacing: 10) {
    DrillNameView(drill: drill)
    DrillDescriptionView(drill: drill)
    DrillTimersView(drill: drill)
  }
  .preferredColorScheme(.dark)
  .dynamicTypeSize(.medium)
}
