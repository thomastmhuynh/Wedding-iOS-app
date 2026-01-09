//
//  DrawingScreen.swift
//  Wedding
//
//  Created by Thomas Huynh on 1/8/26.
//
import SwiftUI
import PencilKit
import SwiftData

struct DrawingScreen: View {
    @Environment(\.modelContext) private var modelContext
    @State private var canvasViewRef = PKCanvasView()
    @Bindable var canvasArea: CanvasArea

    var body: some View {
        // Save only on Done
        DrawingView(canvasArea: canvasArea, saveContinuously: true)
            .background(RepresentedCanvasView(canvasView: $canvasViewRef))
    }
}

// Helper to keep a reference to the underlying PKCanvasView
struct RepresentedCanvasView: UIViewRepresentable {
    @Binding var canvasView: PKCanvasView
    func makeUIView(context: Context) -> PKCanvasView { canvasView }
    func updateUIView(_ uiView: PKCanvasView, context: Context) {}
}
