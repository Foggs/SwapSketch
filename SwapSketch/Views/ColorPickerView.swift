//
//  ColorPickerView.swift
//  SwapSketch
//
//  Created by rfoggo on 1/4/26.
//

import SwiftUI

struct ColorPickerView: View {
    /// The view model - observed, not owned
    @ObservedObject var viewModel: DrawingViewModel

    var body: some View {
        HStack(spacing: 8) {
            ForEach(Color.drawingPresets, id: \.self) { color in
                ColorButton(
                    color: color,
                    isSelected: viewModel.currentColor == color,
                    action: { viewModel.selectColor(color) }
                )
            }
        }
    }
}

/// Button for selecting a color
private struct ColorButton: View {
    let color: Color
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(color)
                    .frame(width: 35, height: 35)
                    .overlay(
                        Circle()
                            .stroke(Color.primary.opacity(0.2), lineWidth: 1)
                    )
                
                if isSelected {
                    Circle()
                        .stroke(Color.primary, lineWidth: 3)
                        .frame(width: 45, height: 45)
                }
            }
            .frame(width: 45, height: 45)
        }
    }
}

#Preview {
    ColorPickerView(viewModel: DrawingViewModel())
        .padding()
        .background(Color(.systemGray6))
}
