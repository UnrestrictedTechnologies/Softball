//
//  PaywallView.swift
//  TempusKit
//
//  Created by Sean Magrann on 3/2/25.
//

import StoreKit
import SwiftUI

struct PaywallView: View {
  @Environment(\.appName) var appName
  @Environment(PurchaseManager.self) var purchaseManager
  @Environment(\.dismiss) private var dismiss
  var body: some View {
    ZStack {
      DrillImageView(drill: appName.drills[0])
      VStack {
        SubscriptionStoreView(groupID: "21643344")
          .padding(.top)
        VStack(spacing: 10) {
          Text("[End User License Agreement](https://www.apple.com/legal/internet-services/itunes/dev/stdeula/)")
            .font(.caption)
          Text("[Privacy Policy](https://app.websitepolicies.com/policies/view/91l44bfk)")
            .font(.caption)
        }
        .padding(.vertical)
      }
    }
  }
}

#Preview {
  @Previewable
  @State var purchaseManager = PurchaseManager()
  PaywallView()
    .environment(purchaseManager)
    .environment(\.appName, .softball)
    .task {
      await purchaseManager.loadProducts(appName: .softball)
    }
    .preferredColorScheme(.dark)
}
