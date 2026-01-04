//
//  ContentView.swift
//  SwapSketch
//
//  Created by rfoggo on 1/4/26.
//

import SwiftUI

struct ContentView: View {
    // MARK: - Properties
        
    /// The main view model - created and owned by this view
    @StateObject private var viewModel = DrawingViewModel()
    
    // MARK: - Body
    var body: some View {
        VStack(spacing: 0) {
            // Main canvas area
            CanvasView(viewModel: viewModel)
            
            // Toolbar at the top
            ToolbarView(viewModel: viewModel)
                .padding()
            ScrollView(.horizontal, showsIndicators: false) {
                ColorPickerView(viewModel: viewModel)
                    .padding()
            }
        }
        .background(Color(.systemGray6))

    }
}

#Preview {
    ContentView()
}
