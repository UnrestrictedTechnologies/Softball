//
//  EnvironmentValues+Extension.swift
//  TempusKit
//
//  Created by Sean Magrann on 3/2/25.
//

import Foundation
import SwiftUI

extension EnvironmentValues {
  var appName: AppName {
    get { self[AppNameKey.self] }
    set { self[AppNameKey.self] = newValue }
  }
}


