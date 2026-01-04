//
//  ToolbarView.swift
//  SwapSketch
//
//  Created by rfoggo on 1/4/26.
//

import SwiftUI

/// Toolbar containing drawing tools and color picker
struct ToolbarView: View {
    // MARK: - Properties
    
    /// The view model - observed, not owned
    @ObservedObject var viewModel: DrawingViewModel
    
    // MARK: - Body
    
    var body: some View {
        HStack(spacing:10) {
            // Tool selection buttons
            toolButtons
            
            Spacer()

            // Undo button
            undoButton
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, y: 2)
    }
    
    // MARK: - View Components
    
    /// Tool selection buttons
    private var toolButtons: some View {
        HStack(spacing: 12) {
            ForEach([ToolType.pen, .pencil, .marker, .eraser], id: \.self) { tool in
                ToolButton(
                    tool: tool,
                    isSelected: viewModel.currentTool == tool,
                    action: { viewModel.selectTool(tool) }
                )
            }
        }
    }
    
    /// Color picker with preset colors
//    private var colorPicker: some View {
//        HStack(spacing: 8) {
//            ForEach(Color.drawingPresets, id: \.self) { color in
//                ColorButton(
//                    color: color,
//                    isSelected: viewModel.currentColor == color,
//                    action: { viewModel.selectColor(color) }
//                )
//            }
//        }
//    }
    
    /// Undo button
    private var undoButton: some View {
        Button(action: { viewModel.undo() }) {
            Image(systemName: "arrow.uturn.backward")
                .font(.title3)
                .foregroundColor(viewModel.canUndo ? .blue : .gray)
                .frame(width: 44, height: 44)
        }
        .disabled(!viewModel.canUndo)
    }
}

// MARK: - Supporting Views

/// Button for selecting a drawing tool
private struct ToolButton: View {
    let tool: ToolType
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: tool.iconName)
                .font(.title3)
                .foregroundColor(isSelected ? .white : .primary)
                .frame(width: 44, height: 44)
                .background(isSelected ? Color.blue : Color.clear)
                .cornerRadius(8)
        }
    }
}



#Preview {
    ToolbarView(viewModel: DrawingViewModel())
        .padding()
        .background(Color(.systemGray6))
}
