//
//  FirstResponderTextField.swift
//  Softball
//
//  Created by Sean Magrann on 11/26/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.
//

import SwiftUI

struct FirstResponderTextField: UIViewRepresentable {
  func makeUIView(context: Context) -> UITextField {
    let textField = UITextField()
    textField.keyboardType = .decimalPad
    textField.becomeFirstResponder()
    return textField
  }
  
  func updateUIView(_ uiView: UITextField, context: Context) { }
}
