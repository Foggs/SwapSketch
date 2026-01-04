//
//  ContentView.swift
//  SwapSketch
//
//  Created by rfoggo on 1/4/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "pencil.tip.crop.circle")
                .font(.system(size: 80))
                .foregroundColor(.blue)
            
            Text("SketchDuel")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Solo Mode MVP")
                .font(.title3)
                .foregroundColor(.secondary)
            
            Text("Lesson 1: Project Setup")
                .font(.caption)
                .foregroundColor(.gray)
                .padding(.top)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
