//
//  CircularSliderView.swift
//  Softball
//
//  Created by Sean Magrann on 11/25/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.
//

import SwiftUI

struct CircularSliderView: View {
  @Environment(TimerViewModel.self) var viewModel
  var timerNumber: Int
  var color: Color {
    switch timerNumber {
      case 1: return .red
      case 2: return .white
      case 3: return .blue
      default: return .clear
    }
  }
  @Binding var showTimerUpdateView: Bool
  
  var body: some View {
    HStack(alignment: .center) {
      ZStack {
        Circle()
          .trim(from: 0, to: 0.75)
          .stroke(Color(uiColor: UIColor.tertiarySystemGroupedBackground), style: StrokeStyle(lineWidth: 10.0, lineCap: .round))
          .rotationEffect(Angle(degrees: 135))
          .overlay(content: {
            VStack {
              Text("Timer")
              Text(timerNumber.formatted())
            }
            .font(.custom("HelveticaNeue-thin", size: 15))
            .fontWeight(.black)
            .foregroundStyle(Color.secondary)
          })
          .overlay {
            switch timerNumber {
              case 1: makeOverlayText(viewModel.timer1Value)
              case 2: makeOverlayText(viewModel.timer2Value)
              case 3: makeOverlayText(viewModel.timer3Value)
              default: EmptyView()
            }
          }
        switch timerNumber {
          case 1: if viewModel.timer1Value > 0.0 { makeProgressSemiCircle(viewModel.timer1Counter, viewModel.timer1Value) }
          case 2: if viewModel.timer2Value > 0.0 { makeProgressSemiCircle(viewModel.timer2Counter, viewModel.timer2Value) }
          case 3: if viewModel.timer3Value > 0.0 { makeProgressSemiCircle(viewModel.timer3Counter, viewModel.timer3Value) }
          default: EmptyView()
        }
      }
      .frame(width: 90, height: 90, alignment: .center)
      Spacer()
      switch timerNumber {
        case 1: makeCountdownText(viewModel.timer1Counter)
        case 2: makeCountdownText(viewModel.timer2Counter)
        case 3: makeCountdownText(viewModel.timer3Counter)
        default: EmptyView()
      }
    }
    .contentShape(Rectangle())
    .onTapGesture {
      showTimerUpdateView.toggle()
    }
    .padding(.horizontal, 40)
    .padding(.vertical)
    .environment(\.colorScheme, .dark)
  }
  
  @ViewBuilder func makeOverlayText(_ value: Double) -> some View {
    Text("\(value, specifier: "%.2f")")
      .font(.custom("HelveticaNeue-thin", size: 15))
      .fontWeight(.black)
      .offset(y: 40)
      .foregroundStyle(Color.secondary)
  }
  
  @ViewBuilder func makeProgressSemiCircle(_ progress: Double, _ max: Double) -> some View {
    Circle()
      .trim(from: 0, to: (progress / max) * 0.75)
      .stroke(color, style: StrokeStyle(lineWidth: 10.0, lineCap: .round))
      .rotationEffect(Angle(degrees: 135))
  }
  
  @ViewBuilder func makeCountdownText(_ counter: Double) -> some View {
    Text("\(counter, specifier: "%0.2f")s")
      .font(.custom("HelveticaNeue-thin", size: 80))
      .fontWeight(.semibold)
      .foregroundStyle(color)
  }
}

#Preview {
  @Previewable
  @State var value: Int = 1
  NavigationStack {
    ScrollView {
      VStack {
        CircularSliderView(timerNumber: 1, showTimerUpdateView: .constant(false))
        CircularSliderView(timerNumber: 2, showTimerUpdateView: .constant(false))
        CircularSliderView(timerNumber: 3, showTimerUpdateView: .constant(false))
      }
      .dynamicTypeSize(DynamicTypeSize.xSmall...DynamicTypeSize.xLarge)
    }
    .environment(TimerViewModel(isPreview: true))
    .navigationTitle("Timers")
    .toolbar {
      ToolbarItem {
        VStack {
          Stepper("", value: $value, in: 1...3)
          Text("Add Timer")
            .font(.callout)
            .foregroundStyle(.secondary)
            .padding(.bottom, 20)
        }
      }
    }
  }
}
