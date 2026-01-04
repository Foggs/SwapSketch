//
//  DrawingViewModel.swift
//  SwapSketch
//
//  Created by rfoggo on 1/4/26.
//

import SwiftUI
import Combine
import PencilKit

/// ViewModel that manages the drawing state and logic
class DrawingViewModel: ObservableObject {
    // MARK: - Published Properties
        
    /// The current drawing tool selected by the user
    @Published var currentTool: ToolType = .pen
        
    /// The current color for drawing
    @Published var currentColor: Color = .black
        
    /// The PencilKit drawing data
    @Published var drawing = PKDrawing()
        
    /// Whether undo is available
    @Published var canUndo: Bool = false
    
        
    // MARK: - Private Properties
    
    /// Reference to the PKCanvasView (will be set from the view)
    private var canvasView: PKCanvasView?
        
    // MARK: - Initialization
    // TODO: Lesson 3 - Add PencilKit integration
    
    init() {
            // Start with pen tool and black color
            setupDefaultTool()
        }
        
        // MARK: - Public Methods
        
        /// Sets up the canvas view reference
        func setCanvasView(_ canvas: PKCanvasView) {
            self.canvasView = canvas
            updateToolInCanvas()
        }
        
        /// Changes the current drawing tool
        func selectTool(_ tool: ToolType) {
            currentTool = tool
            updateToolInCanvas()
        }
        
        /// Changes the current drawing color
        func selectColor(_ color: Color) {
            currentColor = color
            updateToolInCanvas()
        }
        
        /// Performs undo operation
        func undo() {
            canvasView?.undoManager?.undo()
            updateUndoState()
        }
        
        /// Updates the drawing when canvas changes
        func drawingChanged(_ newDrawing: PKDrawing) {
            drawing = newDrawing
            updateUndoState()
        }
        
        // MARK: - Private Methods
        
        /// Sets up the default tool (pen with black color)
        private func setupDefaultTool() {
            // This will be called when ViewModel is created
        }
        
        /// Updates the tool in the actual PKCanvasView
        private func updateToolInCanvas() {
            guard let canvas = canvasView else { return }
            
            let tool: PKInkingTool
            let uiColor = UIColor(currentColor)
            
            switch currentTool {
            case .pen:
                tool = PKInkingTool(.pen, color: uiColor, width: 5)
            case .pencil:
                tool = PKInkingTool(.pencil, color: uiColor, width: 5)
            case .marker:
                tool = PKInkingTool(.marker, color: uiColor, width: 20)
            case .eraser:
                canvas.tool = PKEraserTool(.vector)
                return
            }
            
            canvas.tool = tool
        }
        
        /// Updates whether undo is available
        private func updateUndoState() {
            canUndo = canvasView?.undoManager?.canUndo ?? false
        }
}
