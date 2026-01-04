//
//  ColorPickerView.swift
//  SwapSketch
//
//  Created by rfoggo on 1/4/26.
//

import SwiftUI

struct ColorPickerView: View {
    var body: some View {
        HStack(spacing: 16) {
            Text("ColorPickerView View")
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#Preview {
    ColorPickerView()
}
