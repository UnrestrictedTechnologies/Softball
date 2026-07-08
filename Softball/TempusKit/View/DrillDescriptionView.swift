//
//  DrillDescriptionView.swift
//  TempusKit
//
//  Created by Sean Magrann on 12/6/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.

import SwiftUI

struct DrillDescriptionView: View {
  var drill: AppDrillModel
  var body: some View {
    HStack {
      Text(drill.description)
        .foregroundStyle(.white)
        .fixedSize(horizontal: false, vertical: true)
      Spacer()
    }
    .padding()
  }
}

#Preview {
  DrillDescriptionView(drill:
      .init(
        name: "Elite Speed",
        description: "A simple but incredibly effective at pushing the pace and developing a mental clock for elite baserunners and slappers.",
        timerCount: 1,
        timerOne: 2.65,
        timerTwo: 0,
        timerThree: 0,
        timerImage: "elite-speed",
        image: "softball1"
      )
  )
  .preferredColorScheme(.dark)
}
