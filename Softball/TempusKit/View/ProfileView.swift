//
//  ProfileView.swift
//  Softball
//
//  Created by Sean Magrann on 9/20/20.
//  Copyright © 2020 Sean Magrann. All rights reserved.
//

import StoreKit
import SwiftUI

struct ProfileView: View {
  @Environment(\.appName) var appName
  @Environment(PurchaseManager.self) var purchaseManager
  @State var model: ProfileViewModel?

  var body: some View {
    @Bindable var purchaseManager = purchaseManager
    NavigationStack {
      if let model {
        @Bindable var model = model
        List {
          Section(header: Text("TIMER SOUND SETTINGS")) {
            NavigationLink {
              SoundsView(timer: .constant(1))
                .environment(model)
                .navigationBarTitle(Text("Sounds"))
            } label: {
              HStack {
                Text("Timer One")
                Spacer()
                Text(model.timerSound1)
                  .font(.caption)
              }
            }
            NavigationLink {
              SoundsView(timer: .constant(2))
                .environment(model)
                .navigationBarTitle(Text("Sounds"))
            } label: {
              HStack {
                Text("Timer Two")
                Spacer()
                Text(model.timerSound2)
                  .font(.caption)
              }
            }
            NavigationLink {
              SoundsView(timer: .constant(3))
                .environment(model)
                .navigationBarTitle(Text("Sounds"))
            } label: {
              HStack {
                Text("Timer Three")
                Spacer()
                Text(model.timerSound3)
                  .font(.caption)
              }
            }
          }
          if !purchaseManager.products.isEmpty {
            Section {
              ForEach(purchaseManager.products) { product in
                let isCurrent: Bool = purchaseManager.purchasedProductIDs.contains(product.id)
                HStack {
                  VStack(alignment: .leading, spacing: 10) {
                    Text(product.displayName)
                    Text(product.description)
                      .font(.caption)
                      .foregroundStyle(.secondary)
                    if isCurrent {
                      HStack {
                        Image(systemName: "checkmark.circle.fill")

                        Text("Current Purchase")
                      }
                      .font(.callout)
                      .foregroundStyle(.green)
                    }
                  }
                  Spacer()
                  Button("$\(product.price)") {
                    Task {
                      do {
                        try await purchaseManager.purchase(product)
                      } catch {
                        purchaseManager.storeKitError = error
                        purchaseManager.showAlert = true
                      }
                    }
                  }
                  .disabled(isCurrent)
                  .padding(.leading)
                }
              }
              Button("Restore Purchases") {
                Task {
                  do {
                    try await AppStore.sync()
                  } catch {
                    purchaseManager.storeKitError = error
                    purchaseManager.showAlert = true
                  }
                }
              }

            } header: {
              Text("Subscriptions")
            }
          }
          Section {
            Text("[End User License Agreement](https://www.apple.com/legal/internet-services/itunes/dev/stdeula/)")
            Text("[Privacy Policy](https://app.websitepolicies.com/policies/view/91l44bfk)")
          }
        }
        .refreshable {
          await purchaseManager.loadProducts(appName: appName)
        }
        .navigationBarTitle(Text("Profile"))
        .alert("Something went wrong!", isPresented: $purchaseManager.showAlert) {
          Button("OK") {
            purchaseManager.storeKitError = nil
            purchaseManager.showAlert = false
          }
        } message: {
          Text("\(purchaseManager.storeKitError?.localizedDescription ?? "An unexpected error occurred.") Please try again later.")
        }
      }
    }
    .task {
      if model == nil {
        model = .init()
        model?.getTimerSound1()
        model?.getTimerSound2()
        model?.getTimerSound3()
      }
    }
  }
}

#Preview {
  @Previewable
  @State var purchaseManager = PurchaseManager(isPreview: true)
  ProfileView()
    .environment(purchaseManager)
    .environment(\.appName, .softball)
    .task {
      await purchaseManager.loadProducts(appName: .softball)
      
    }
    .preferredColorScheme(.dark)
}
