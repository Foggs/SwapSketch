//
//  CanvasView.swift
//  SwapSketch
//
//  Created by rfoggo on 1/4/26.
//

import SwiftUI

/// The main drawing canvas view
@MainActor
struct CanvasView: View {
    // MARK: - Properties
        
    /// The view model - observed, not owned
    @Bindable var viewModel: DrawingViewModel
        
    // MARK: - Body
    var body: some View {
        CanvasRepresentable(viewModel: viewModel)
            .border(Color.gray.opacity(0.3), width: 1)
    }
}

#Preview {
    CanvasView(viewModel: DrawingViewModel())
}
