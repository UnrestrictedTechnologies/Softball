//
//  DrillImageView.swift
//  TempusKit
//
//  Created by Sean Magrann on 12/6/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.

import SwiftUI

struct DrillImageView: View {
  var drill: AppDrillModel
  var body: some View {
    ZStack {
      Image(drill.image)
        .resizable()
        .aspectRatio(contentMode: .fill)
        .ignoresSafeArea()
      //ADD and additiona .black to middle of colors array to create a more prominenet black fade
      LinearGradient(colors: [Color.black, .clear], startPoint: .bottom, endPoint: .top)
        .padding(.trailing, -20)
        .ignoresSafeArea()
    }
    .ignoresSafeArea()
  }
}

#Preview {
  TabView {
    HStack {
      DrillImageView(drill:
          .init(
            name: "Elite Speed",
            description: "A simple but incredibly effective at pushing the pace and developing a mental clock for elite baserunners and slappers.",
            timerCount: 1,
            timerOne: 2.65,
            timerTwo: 0,
            timerThree: 0,
            timerImage: "elite-speed",
            image: "softball6"
          )
      )
    }
  }
}

