//
//  ScoutingView.swift
//  Softball
//
//  Created by Sean Magrann on 1/23/22.
//  Copyright © 2022 Sean Magrann. All rights reserved.
//

import SwiftData
import SwiftUI
import CoreData

struct ScoutingView: View {
  @Environment(\.modelContext) var modelContext
  @State var teamName: String = ""
  @State var isPresented: Bool = false
  @State var selectedTeam: Team?
  @State var selectedPlayer: Player?
  
  var body: some View {
    NavigationStack {
      VStack {
        HStack {
          TextField("Add a Team", text: $teamName)
            .keyboardType(.alphabet)
            .textInputAutocapitalization(.words)
            .autocorrectionDisabled(true)
            .textFieldStyle(RoundedBorderTextFieldStyle())
          Image(systemName: "plus.square.fill.on.square.fill")
            .padding()
            .font(.title2)
            .contentShape(Rectangle())
            .onTapGesture { saveTeam() }
            .disabled(teamName.isEmpty)
            .opacity(teamName.isEmpty ? 0.25 : 1.0)
        }.padding(.horizontal)
        ScoutingListView(isPresented: $isPresented, selectedTeam: $selectedTeam, selectedPlayer: $selectedPlayer)
        Spacer()
      }
      .navigationTitle("Scouted Players")
      .toolbar {
        ToolbarItem(placement: .navigationBarLeading) {
          EditButton()
        }
      }
      .sheet(isPresented: $isPresented, onDismiss: {
        isPresented = false
        selectedPlayer = nil
        StopwatchViewModel.shared.stopTimer()
        StopwatchViewModel.shared.reset()
      }) {
        AddScoutedPlayerView(team: $selectedTeam, player: $selectedPlayer)
          .presentationDragIndicator(.visible)
      }
    }
  }
  
  func saveTeam() {
    let team = Team()
    team.createdAt = Date()
    team.name = teamName
    modelContext.insert(team)
    teamName = ""
  }
}

#Preview {
  ScoutingView()
}

