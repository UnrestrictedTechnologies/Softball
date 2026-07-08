//
//  DrillNameView.swift
//  TempusKit
//
//  Created by Sean Magrann on 12/6/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.

import SwiftUI

struct DrillNameView: View {
  var drill: AppDrillModel
  var body: some View {
    HStack {
      Text(drill.name.capitalized)
        .foregroundStyle(.white)
        .font(.title)
        .bold()
      Spacer()
    }
    .padding()
  }
}
#Preview {
  let drill: AppDrillModel = .init(
    name: "Short game at speed",
    description: "A much more impactful method of working your corners and pitchers on bunt defense. This drill is designed to feel the pressure of a speedy short game. Make sure to bunt the ball within both bad bunt distances and good.",
    timerCount: 1,
    timerOne: 2.75,
    timerTwo: 0,
    timerThree: 0,
    timerImage: "short-game-at-speed",
    image: "softball4"
  )
  VStack {
    DrillNameView(drill: drill)
    DrillDescriptionView(drill: drill)
    DrillTimersView(drill: drill)
  }
  .preferredColorScheme(.dark)
  .dynamicTypeSize(.medium)
}
