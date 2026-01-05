//
//  CanvasRepresentable.swift
//  SwapSketch
//
//  Created by Dada on 1/4/26.
//

import SwiftUI
import PencilKit

/// SwiftUI wrapper for PKCanvasView
struct CanvasRepresentable: UIViewRepresentable {
    
    // MARK: - Properties
    
    /// The ViewModel that manages drawing state
    @ObservedObject var viewModel: DrawingViewModel
    
    // MARK: - UIViewRepresentable Methods
    
    /// Creates the PKCanvasView
    func makeUIView(context: Context) -> PKCanvasView {
        let canvas = PKCanvasView()
        
        // Configure canvas
        canvas.drawingPolicy = .anyInput  // Allow finger or Apple Pencil
        canvas.backgroundColor = .white
        canvas.isOpaque = true
        
        // Set the delegate to receive drawing updates
        canvas.delegate = context.coordinator
        
        // Give ViewModel reference to canvas
        viewModel.setCanvasView(canvas)
        
        return canvas
    }
    
    /// Updates the canvas when SwiftUI state changes
    func updateUIView(_ canvas: PKCanvasView, context: Context) {
        // Update canvas drawing if it changed
        if canvas.drawing != viewModel.drawing {
            canvas.drawing = viewModel.drawing
        }
    }
    
    /// Creates the Coordinator to handle PKCanvasViewDelegate
    func makeCoordinator() -> Coordinator {
        Coordinator(viewModel: viewModel)
    }
    
    // MARK: - Coordinator
    
    /// Coordinator handles delegate callbacks from PKCanvasView
    class Coordinator: NSObject, PKCanvasViewDelegate {
        let viewModel: DrawingViewModel
        
        init(viewModel: DrawingViewModel) {
            self.viewModel = viewModel
        }
        
        /// Called whenever the drawing changes
        func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
            // Update ViewModel with new drawing
            viewModel.drawingChanged(canvasView.drawing)
        }
    }
}

#Preview {
    CanvasRepresentable(viewModel: DrawingViewModel())
            .padding()
    }

