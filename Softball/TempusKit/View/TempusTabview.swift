//
//  TempusTabview.swift
//  Softball
//
//  Created by Sean Magrann on 9/20/20.
//  Copyright © 2020 Sean Magrann. All rights reserved.
//

import SwiftUI

struct TempusTabview: View {
  @Environment(\.appName) var appName
  @Environment(PurchaseManager.self) var purchaseManager
  @State var selection: Int = 1
  @State private var showPaywall: Bool = false

  init() {}

  var body: some View {
    @Bindable var purchaseManager = purchaseManager
    TabView(selection: $selection)  {
      DrillsView(selection: $selection)
        .tabItem {
          Image(systemName: "doc.plaintext")
          Text("Drills")
        }.tag(1)
      TimerView()
        .tabItem {
          Image(systemName: "stopwatch")
          Text("Timer")
        }.tag(3)
      ScoutingView()
        .tabItem {
          Image(systemName: "binoculars.fill")
          Text("Scout")
        }.tag(4)
      ProfileView()
        .tabItem {
          Image(systemName: "person.fill")
          Text("Profile")
        }.tag(5)
    }
    .task {
      await purchaseManager.loadProducts(appName: appName)
    }
    .sheet(isPresented: $purchaseManager.showPaywall) {
      PaywallView()
        .interactiveDismissDisabled()
    }
  }
}

#Preview("Softball") {
  TempusTabview()
    .environment(\.appName, .softball)
    .environment(TimerViewModel(isPreview: true))
    .environment(PurchaseManager(isPreview: true))
    .preferredColorScheme(.dark)
}

#Preview("Baseball") {
  TempusTabview()
    .environment(\.appName, .baseball)
    .environment(TimerViewModel(isPreview: true))
    .environment(PurchaseManager(isPreview: true))
    .preferredColorScheme(.dark)
}
