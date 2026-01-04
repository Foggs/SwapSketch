//
//  ToolType.swift
//  SwapSketch
//
//  Created by rfoggo on 1/4/26.
//

import Foundation

/// Represents the different drawing tools available in the app
enum ToolType {
    case pen
    case pencil
    case marker
    case eraser
    
    /// Human-readable name for the tool
    var displayName: String {
        switch self {
        case .pen: return "Pen"
        case .pencil: return "Pencil"
        case .marker: return "Marker"
        case .eraser: return "Eraser"
        }
    }
    
    /// SF Symbol icon name for the tool
    var iconName: String {
        switch self {
        case .pen: return "pencil"
        case .pencil: return "pencil.tip"
        case .marker: return "highlighter"
        case .eraser: return "eraser"
        }
    }
}
