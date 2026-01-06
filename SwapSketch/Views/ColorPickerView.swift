//
//  ColorPickerView.swift
//  SwapSketch
//
//  Created by rfoggo on 1/4/26.
//

import SwiftUI

@MainActor
struct ColorPickerView: View {
    /// The view model - observed, not owned
    @Bindable var viewModel: DrawingViewModel

    var body: some View {
        HStack(spacing: Theme.spacingXs) {
            ForEach(ColorPreset.drawingPresets) { preset in
                ColorButton(
                    color: preset.color,
                    label: preset.name,
                    isSelected: viewModel.currentColor == preset.color,
                    action: { viewModel.selectColor(preset.color) }
                )
            }
        }
    }
}

/// Button for selecting a color
private struct ColorButton: View {
    let color: Color
    let label: String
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
        .accessibilityLabel(label)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    ColorPickerView(viewModel: DrawingViewModel())
        .padding(Theme.padding)
        .background(Color(.systemGray6))
}
