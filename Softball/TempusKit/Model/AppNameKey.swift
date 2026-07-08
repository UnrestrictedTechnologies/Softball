//
//  AppNameKey.swift
//  TempusKit
//
//  Created by Sean Magrann on 3/2/25.
//

import Foundation
import SwiftUI

struct AppNameKey: @preconcurrency EnvironmentKey {
  @MainActor static let defaultValue: AppName = .softball
}
