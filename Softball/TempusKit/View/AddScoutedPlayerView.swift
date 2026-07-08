//
//  AddScoutedPlayerView.swift
//  Softball
//
//  Created by Sean Magrann on 1/23/22.
//  Copyright © 2022 Sean Magrann. All rights reserved.
//

import SwiftUI

struct AddScoutedPlayerView: View {
  @Environment(\.modelContext) var modelContext
  @Environment(\.dismiss) var dismiss
  @State var viewModel = AddScoutedPlayerViewModel()
  @Binding var team: Team?
  @Binding var player: Player?
  var body: some View {
    VStack {
      Form {
        Section {
          TextField("Player Name", text: $viewModel.name)
            .tint(.orange)
            .keyboardType(.alphabet)
            .textInputAutocapitalization(.words)
            .autocorrectionDisabled(true)
          TextField("Jersey", text: $viewModel.jerseyNumber)
            .tint(.orange)
            .keyboardType(.numberPad)
            .textInputAutocapitalization(.words)
            .autocorrectionDisabled(true)
          Text(team?.name ?? "")
          HStack {
            ForEach(BatOrientation.allCases) { orientation in
              VStack {
                Text(orientation.id).font(.system(.callout, design: .rounded))
                Image(systemName: viewModel.battingOrientation == orientation ? "circle.fill" : "circle")
              }
              .foregroundStyle(.orange)
              .frame(maxWidth: .infinity)
              .onTapGesture {
                viewModel.battingOrientation = orientation
              }
            }
          }
        } header: {
          Text("player information")
        }
        StopwatchView(lapTimes: $viewModel.lapTimes)
      }
    }.onAppear {
      viewModel.team = team
      viewModel.player = player
    }
    Button {
      if viewModel.player == nil {
        viewModel.savePlayer(modelContext)
      } else {
        viewModel.updatePlayer(modelContext)
      }
      StopwatchViewModel.shared.stopTimer()
      StopwatchViewModel.shared.reset()
      dismiss()
    } label: {
      Text("SAVE")
    }
    .buttonStyle(.borderedProminent)
    .tint(.red)
    .padding(.bottom, 10)
    .disabled(viewModel.name.isEmpty)
  }
}

#Preview {
  let data = SwiftDataPreviews()
  AddScoutedPlayerView(team: .constant(data.team), player: .constant(data.player1))
    .modelContainer(data.container)
}
