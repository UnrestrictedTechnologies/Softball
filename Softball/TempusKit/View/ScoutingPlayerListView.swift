//
//  SwiftUIView.swift
//  TempusKit
//
//  Created by Sean Magrann on 1/17/25.
//

import SwiftUI
import SwiftData

struct ScoutingPlayerListView: View {
  @Environment(\.modelContext) var modelContext
  @Query private var players: [Player]
  let team: Team
  @Binding private var isPresented: Bool
  @Binding private var selectedTeam: Team?
  @Binding private var selectedPlayer: Player?

  init(team: Team, isPresented: Binding<Bool>, selectedTeam: Binding<Team?>, selectedPlayer: Binding<Player?>) {
    self.team = team
    _isPresented = isPresented
    _selectedTeam = selectedTeam
    _selectedPlayer = selectedPlayer
  }
  var body: some View {
    ForEach(players.filter({ $0.team == team })) { player in
      HStack {
        // Player Jersey Number
        PlayerJerseyView(jerseyNumber: player.jerseyNumber ?? "")
        // Player Name
        PlayerNameView(name: player.name ?? "")
        Spacer()
        VStack(alignment: .leading) {
          Text("Fastest: ")
            .font(.caption)
            .fontWeight(.semibold)
          Text("\(getMinTime(player))")
            .foregroundStyle(.blue)
        }
      }
      .frame(maxWidth: .infinity)
      .contentShape(Rectangle())
      .onTapGesture {
        isPresented = true
        selectedTeam = team
        selectedPlayer = player
      }
      .listRowSeparator(player == team.players?.last ? .hidden : .automatic)
      .swipeActions {
        Button("Delete", systemImage: "trash", role: .destructive) {
          delete(player: player)
        }
      }
    }
  }

  func getMinTime(_ player: Player) -> String {
    guard let times = player.times?.sorted(by: { $0.time ?? 0 < $1.time ?? 0 }), !times.isEmpty, let time = times.first?.time else { return "N/A" }
    return String(format: "%0.02f", time) + "s"
  }

  func delete(player: Player) {
    modelContext.delete(player)
    guard modelContext.hasChanges else { return }
    do {
      try modelContext.save()
    } catch {
      print(error)
    }
  }
}

#Preview {
  let data = SwiftDataPreviews()
  ScoutingPlayerListView(team: data.team, isPresented: .constant(false), selectedTeam: .constant(nil), selectedPlayer: .constant(nil))
    .modelContainer(data.container)
}



struct PlayerJerseyView: View {
  let jerseyNumber: String
  var body: some View {
    Text(jerseyNumber)
      .font(.largeTitle)
      .fontWeight(.bold)
      .padding(.leading)
      .frame(maxWidth: 80, alignment: .leading)
  }
}

struct PlayerNameView: View {
  let name: String
  var body: some View {
    HStack {
      VStack(alignment: .leading) {
        Text("Player Name")
          .font(.caption)
          .fontWeight(.semibold)
        Text(name)
          .foregroundStyle(.blue)
          .fontWeight(.semibold)
      }
      .frame(maxWidth: .infinity, alignment: .leading)
      .padding(.trailing)
    }
  }
}
