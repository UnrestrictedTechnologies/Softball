//
//  UpdateTimerView.swift
//  Softball
//
//  Created by Sean Magrann on 11/26/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.
//

import SwiftUI

struct UpdateTimerView: View {
  @Environment(\.dismiss) private var dismiss
  @FocusState var isFocused: Bool
  @Binding var text: String
  var body: some View {
    VStack {
      ZStack {
        VStack(spacing: 40) {
          ZStack {
            RoundedRectangle(cornerRadius: 12)
              .fill(Color(uiColor: UIColor.tertiarySystemGroupedBackground))
              .frame(height: 60)
            FirstResponderTextField()
              .frame(width: 0, height: 0)
              .opacity(0)
            TextField("", text: $text)
              .padding()
              .keyboardType(.decimalPad)
              .focused($isFocused)
          }
          Button {
            dismiss()
          } label: {
            Text("DONE")
              .font(.largeTitle)
              .fontWeight(.black)
              .foregroundStyle(.red)
          }
        }
        .padding(.vertical)
      }
      .padding()
      Spacer()
    }
    .onAppear {
      isFocused = true
    }
  }
}

#Preview {
  @Previewable
  @State var text: String = ""
  UpdateTimerView(text: $text)
}
