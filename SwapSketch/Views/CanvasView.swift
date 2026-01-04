//
//  CanvasView.swift
//  SwapSketch
//
//  Created by rfoggo on 1/4/26.
//

import SwiftUI

/// The main drawing canvas view
struct CanvasView: View {
    var body: some View {
        Rectangle()
            .fill(Color.white)
            .overlay(
                Text("Canvas View")
                    .foregroundColor(.gray)
            )
            .border(Color.gray.opacity(0.3), width: 1)
    }
}

#Preview {
    CanvasView()
}
