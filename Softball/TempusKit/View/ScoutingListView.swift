//
//  SwiftUIView.swift
//  TempusKit
//
//  Created by Sean Magrann on 12/6/24.
//

import SwiftData
import SwiftUI

struct ScoutingListView: View {
  @Environment(\.modelContext) var modelContext
  @Query(sort: [SortDescriptor(\Team.name, order: .forward)]) var teams: [Team]
  @Binding private var isPresented: Bool
  @Binding private var selectedTeam: Team?
  @Binding private var selectedPlayer: Player?
  @State private var uuid = UUID()

  init(isPresented: Binding<Bool>, selectedTeam: Binding<Team?>, selectedPlayer: Binding<Player?>) {
    _isPresented = isPresented
    _selectedTeam = selectedTeam
    _selectedPlayer = selectedPlayer
  }

  var body: some View {
    List {
      ForEach(teams, id: \.id) { team in
        DisclosureGroup {
          ScoutingPlayerListView(
            team: team,
            isPresented: $isPresented,
            selectedTeam: $selectedTeam,
            selectedPlayer: $selectedPlayer
          )
          .offset(x: -24)
        } label: {
          HStack {
            VStack(alignment: .leading) {
              Text(team.name ?? "")
                .font(.body)
                .bold()
                .textCase(.none)
                .foregroundStyle(.red)
              if let createdAt = team.createdAt {
                Text(createdAt.formatted())
                  .font(.caption)
                  .foregroundStyle(.secondary)
              }
            }
            Spacer()
            Image(systemName: "person.crop.circle.badge.plus")
              .padding(.trailing)
              .font(.title2)
              .onTapGesture {
                isPresented = true
                selectedTeam = team
              }
          }
          .swipeActions {
            Button("Edit", systemImage: "pencil", role: .cancel) {
              //TODO: Do something here
            }
            Button("Delete", systemImage: "trash", role: .destructive) {
              delete(team: team)
            }
          }
        }
      }
    }
    .id(uuid)
  }

  func delete(team: Team) {
    modelContext.delete(team)
    do {
      try modelContext.save()
    } catch {
      print(error)
    }
  }
}

#Preview {
  let data = SwiftDataPreviews()
  NavigationStack {
    ScoutingListView(isPresented: .constant(false), selectedTeam: .constant(nil), selectedPlayer: .constant(nil))
      .modelContainer(data.container)
  }
}
