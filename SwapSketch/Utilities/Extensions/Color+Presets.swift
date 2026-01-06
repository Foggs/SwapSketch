//
//  Color+Presets.swift
//  SwapSketch
//
//  Created by rfoggo on 1/4/26.
//

import SwiftUI

struct ColorPreset: Hashable, Identifiable {
    let name: String
    let color: Color

    var id: String { name }
}

extension ColorPreset {
    /// Preset colors for the color picker
    static let drawingPresets: [ColorPreset] = [
        ColorPreset(name: "Black", color: .black),
        ColorPreset(name: "Red", color: .red),
        ColorPreset(name: "Orange", color: .orange),
        ColorPreset(name: "Yellow", color: .yellow),
        ColorPreset(name: "Green", color: .green),
        ColorPreset(name: "Blue", color: .blue),
        ColorPreset(name: "Purple", color: .purple),
        ColorPreset(name: "Pink", color: .pink)
    ]
}
