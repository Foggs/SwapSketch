//
//  CanvasView.swift
//  SwapSketch
//
//  Created by rfoggo on 1/4/26.
//

import SwiftUI

/// The main drawing canvas view
struct CanvasView: View {
    // MARK: - Properties
        
    /// The view model - observed, not owned
    @ObservedObject var viewModel: DrawingViewModel
        
        // MARK: - Body
    var body: some View {
        ZStack {
            // Canvas background
            Color.white
                    
            // Placeholder for now - we'll add PencilKit in Lesson 3
            VStack(spacing: 20) {
                Image(systemName: "hand.draw")
                    .font(.system(size: 60))
                    .foregroundColor(.gray.opacity(0.5))
                
                Text("Canvas View")
                    .font(.title3)
                    .foregroundColor(.gray)
                
                // Show current tool (to test connection)
                Text("Tool: \(viewModel.currentTool.displayName)")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.top, 8)
                
                // Show current color
                Circle()
                    .fill(viewModel.currentColor)
                    .frame(width: 30, height: 30)
                    .overlay(
                        Circle()
                            .stroke(Color.gray, lineWidth: 1)
                    )
            }
        }
        .border(Color.gray.opacity(0.3), width: 1)
    }
}

#Preview {
    CanvasView(viewModel: DrawingViewModel())
}
