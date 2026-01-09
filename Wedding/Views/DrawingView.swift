//
//  DrawingView.swift
//  Wedding
//
//  Created by Thomas Huynh on 1/8/26.
//


import SwiftUI
import PencilKit
import SwiftData

struct DrawingView: UIViewRepresentable {
    @Environment(\.modelContext) private var modelContext
    @Bindable var canvasArea: CanvasArea

    // Control when to save:
    // - If true, we save on every drawing change.
    // - If false, you can trigger save from outside (e.g., a Done button in a parent view).
    var saveContinuously: Bool = true
    
    private let toolPicker = PKToolPicker()

    func makeUIView(context: Context) -> PKCanvasView {
        let canvas = PKCanvasView()
        canvas.drawing = canvasArea.drawing
        
        //Tool Picker
        toolPicker.setVisible(true, forFirstResponder: canvas)
        toolPicker.addObserver(canvas)
        canvas.becomeFirstResponder()
        
        canvas.delegate = context.coordinator
        return canvas
    }

    func updateUIView(_ uiView: PKCanvasView, context: Context) {
        // Keep UI in sync if model changed externally
        if uiView.drawing != canvasArea.drawing {
            uiView.drawing = canvasArea.drawing
        }
        context.coordinator.saveContinuously = saveContinuously
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self, modelContext: modelContext)
    }

    final class Coordinator: NSObject, PKCanvasViewDelegate {
        let parent: DrawingView
        let modelContext: ModelContext
        var saveContinuously: Bool

        init(_ parent: DrawingView, modelContext: ModelContext, saveContinuously: Bool = true) {
            self.parent = parent
            self.modelContext = modelContext
            self.saveContinuously = saveContinuously
        }

        func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
            guard saveContinuously else { return }
            // Write back to the model and save
            parent.canvasArea.drawing = canvasView.drawing
            parent.canvasArea.drawingData = canvasView.drawing.dataRepresentation()
            do {
                try modelContext.save()
            } catch {
                // Handle save error (log or surface to UI as needed)
                print("Failed to save drawing: \\(error)")
            }
        }
    }

    // Call this from a parent view when the user taps Done (if not saving continuously)
    func saveCurrentDrawing(_ canvasView: PKCanvasView) {
        canvasArea.drawing = canvasView.drawing
        canvasArea.drawingData = canvasView.drawing.dataRepresentation()
        do {
            try modelContext.save()
        } catch {
            print("Failed to save drawing: \\(error)")
        }
    }
}
