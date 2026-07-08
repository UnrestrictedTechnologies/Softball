//
//  PurchaseManager.swift
//  TempusKit
//
//  Created by Sean Magrann on 3/2/25.
//

import Foundation
import StoreKit

@MainActor
@Observable
final class PurchaseManager {
  private(set) var products: [Product] = []
  private(set) var purchasedProductIDs = Set<String>()
  private var updates: Task<Void, Never>? = nil
  var showPaywall: Bool = false
  var storeKitError: Error?
  var showAlert: Bool = false

  init() {
    updates = observeTransactionUpdates()
  }

  init(isPreview: Bool) {
    purchasedProductIDs.insert("TAS03012025ARM")
  }

  func loadProducts(appName: AppName) async {
    guard products.isEmpty else { return }
    do {
      products = try await Product.products(for: appName.storeKitProductIDs).sorted(by: { $0.price < $1.price })
    } catch {
      storeKitError = error
      showAlert = true
    }
  }

  func purchase(_ product: Product) async throws {
    let result = try await product.purchase()
    switch result {
    case let .success(.verified(transaction)):
      await transaction.finish()
      await updatePurchasedProducts()
    case let .success(.unverified(_, error)):
      // Purchase succeeded but the transaction/receipt can't be verified (e.g. jailbroken device)
      print(error)
    case .pending:
      // Waiting on Strong Customer Authentication or Ask to Buy approval
      break
    case .userCancelled:
      break
    @unknown default:
      break
    }
  }

  func updatePurchasedProducts() async {
    for await result in Transaction.currentEntitlements {
      guard case .verified(let transaction) = result else { continue }

      if transaction.revocationDate == nil {
        self.purchasedProductIDs.insert(transaction.productID)
      } else {
        self.purchasedProductIDs.remove(transaction.productID)
      }
    }
    showPaywall = purchasedProductIDs.isEmpty
  }

  private func observeTransactionUpdates() -> Task<Void, Never> {
    Task(priority: .background) { [unowned self] in
      for await _ in Transaction.updates {
        await updatePurchasedProducts()
      }
    }
  }
}
