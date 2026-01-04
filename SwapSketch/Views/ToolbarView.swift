//
//  ToolbarView.swift
//  SwapSketch
//
//  Created by rfoggo on 1/4/26.
//

import SwiftUI

/// Toolbar containing drawing tools and color picker
struct ToolbarView: View {
    var body: some View {
        HStack(spacing: 16) {
            Text("Toolbar View")
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#Preview {
    ToolbarView()
}
