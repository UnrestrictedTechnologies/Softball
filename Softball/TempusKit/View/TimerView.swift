//
//  TimerView.swift
//  Softball
//
//  Created by Sean Magrann on 9/27/20.
//  Copyright © 2020 Sean Magrann. All rights reserved.
//

import SwiftUI

struct TimerView: View {
  @Environment(TimerViewModel.self) var viewModel
  @State private var showTimer1UpdateView: Bool = false
  @State private var showTimer2UpdateView: Bool = false
  @State private var showTimer3UpdateView: Bool = false
  
  init() { }
  
  var body: some View {
    NavigationStack {
      @Bindable var viewModel = viewModel
      VStack {
        switch viewModel.timerCount {
        case 1:
          CircularSliderView(timerNumber: 1, showTimerUpdateView: $showTimer1UpdateView)
        case 2:
          CircularSliderView(timerNumber: 1, showTimerUpdateView: $showTimer1UpdateView)
          CircularSliderView(timerNumber: 2, showTimerUpdateView: $showTimer2UpdateView)
        case 3:
          CircularSliderView(timerNumber: 1, showTimerUpdateView: $showTimer1UpdateView)
          CircularSliderView(timerNumber: 2, showTimerUpdateView: $showTimer2UpdateView)
          CircularSliderView(timerNumber: 3, showTimerUpdateView: $showTimer3UpdateView)
        default:
          EmptyView()
        }
        Spacer()
        if (viewModel.timerCount == 1 && viewModel.timer1Value > 0) ||
            (viewModel.timerCount == 2 && viewModel.timer1Value > 0 && viewModel.timer2Value > 0) ||
            (viewModel.timerCount == 3 && viewModel.timer1Value > 0 && viewModel.timer2Value > 0 && viewModel.timer3Value > 0) {
          Button {
            viewModel.startTimers()
          } label: {
            VStack(alignment: .center, spacing: 0) {
              Text("START")
                .font(.custom("HelveticaNeue-medium", size: 40))
                .foregroundStyle(Color.secondary)
                .opacity(viewModel.aTimerIsRunning ? 0.5 : 1.0)
                .contentShape(Rectangle())
              Text("PRESSURE")
                .foregroundStyle(.red)
                .fontWeight(.bold)
            }
            .frame(width: 200, height: 200)
          }
          .disabled(viewModel.aTimerIsRunning)
          .buttonStyle(.plain)
        }
      }
      .environment(viewModel)
      .navigationTitle("Timers")
      .dynamicTypeSize(.medium)
      .toolbar {
        ToolbarItem {
          VStack(alignment: .center) {
            Stepper("", value: $viewModel.timerCount, in: 1...3)
              .contentShape(Rectangle())
            Text("Add Timer")
              .font(.callout)
              .foregroundStyle(.secondary)
          }
          .padding(.vertical, 20)
        }
        ToolbarItem(placement: .topBarLeading) {
          Image("tempus")
            .resizable()
            .frame(width: 40, height: 40)
            .padding(10)
        }
      }
      .background(
        Image("tempus")
          .aspectRatio(contentMode: .fill)
          .opacity(0.1)
      )
    }
    .onAppear {
      DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
        viewModel.didSetFromDrills = false
      }
    }
    .onChange(of: viewModel.timerCount) { oldValue, newValue in
      guard !viewModel.didSetFromDrills else { return }
      if newValue == 2 && oldValue != 3 {
        showTimer2UpdateView = true
      }
      
      if newValue == 3 {
        showTimer3UpdateView = true
      }
    }
    .sheet(isPresented: $showTimer1UpdateView) {
      @Bindable var viewModel = viewModel
      UpdateTimerView(text: $viewModel.timer1String)
        .presentationDetents([.height(150)])
    }
    .sheet(isPresented: $showTimer2UpdateView) {
      @Bindable var viewModel = viewModel
      UpdateTimerView(text: $viewModel.timer2String)
        .presentationDetents([.height(150)])
    }
    .sheet(isPresented: $showTimer3UpdateView) {
      @Bindable var viewModel = viewModel
      UpdateTimerView(text: $viewModel.timer3String)
        .presentationDetents([.height(150)])
    }
  }
}

#Preview {
  @Previewable
  @State var viewModel: TimerViewModel = TimerViewModel(isPreview: true)
  TimerView()
    .environment(viewModel)
    .dynamicTypeSize(DynamicTypeSize.xSmall...DynamicTypeSize.xLarge)

}
