//import SwiftUI
//import PencilKit
//
//struct CanvasView: UIViewRepresentable {
//    @Binding var zoomScale: CGFloat
//    @Binding var drawing: PKDrawing
//    
//    typealias UIViewType = PKCanvasView
//    private let toolPicker = PKToolPicker()
//    
//    func makeUIView(context: Context) -> PKCanvasView {
//        let canvasView = PKCanvasView()
//        
//        canvasView.drawing = drawing
//        canvasView.tool = PKInkingTool(.pen, color: .blue, width: 30)
//        
//        //Zoom
//        canvasView.minimumZoomScale = .zero
//        canvasView.maximumZoomScale = 10
//        canvasView.zoomScale = zoomScale
//        
//        //Tool Picker
//        toolPicker.setVisible(true, forFirstResponder: canvasView)
//        toolPicker.addObserver(canvasView)
//        canvasView.becomeFirstResponder()
//        return canvasView
//    }
//    
//    func updateUIView(_ uiView: PKCanvasView, context: Context) {
//        if drawing != uiView.drawing {
//            uiView.drawing = drawing
//        }
//        uiView.zoomScale = zoomScale
//    }
//}
//
//extension CanvasView {
//    func makeCoordinator() -> Coordinator {
//        Coordinator(self)
//    }
//    
//    class Coordinator: NSObject, PKCanvasViewDelegate, PKToolPickerObserver {
//        var parent: CanvasView
//        
//        init(_ parent: CanvasView) {
//            self.parent = parent
//        }
//        
//        // MARK: UIScrollViewDelegate
//        func scrollViewDidZoom(_ scrollView: UIScrollView) {
//            DispatchQueue.main.async {
//                self.parent.zoomScale = scrollView.zoomScale
//            }
//        }
//        
//        // MARK: PKCanvasViewDelegate
//        func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
//            DispatchQueue.main.async {
//                self.parent.drawing = canvasView.drawing
//            }
//        }
//        
//    }
//}
//
//struct DrawingView2: View {
//    @State private var canvasZoomScale: CGFloat = 1.0
//    @State private var drawing = PKDrawing()
//    @Environment(\.modelContext) var modelContext
//    
//    init(canvasArea: CanvasArea){
//        self.drawing = canvasArea.drawing
//    }
//    
//    
//    var body: some View {
//        NavigationStack {
//            CanvasView(
//                zoomScale: $canvasZoomScale,
//                drawing: $drawing
//            )
//            .navigationTitle(Text("Drawing"))
//            .navigationBarTitleDisplayMode(.inline)
//            .ignoresSafeArea(.container)
//            .toolbar(content: {
//                ToolbarItem(placement: .topBarTrailing, content: {
//                    HStack(spacing: 0) {
//                        Button(action: {
//                            self.canvasZoomScale *= 1.2
//                        }, label: {
//                            Image(systemName: "plus.magnifyingglass")
//                        })
//                        
//                        Button(action: {
//                            self.canvasZoomScale *= 0.8
//                        }, label: {
//                            Image(systemName: "minus.magnifyingglass")
//                        })
//                        
//                        Button(action: {
//                            guard let saveURL = Self.saveURL
//                                    else { return }
//                            do {
//                                let data = drawing.dataRepresentation()
//                                try data.write(to: saveURL)
//                            } catch(_) {
//                                print("Error saving")
//                            }
//                        }, label: {
//                            Text("save")
//                        })
//                    }
//                })
//            })
//        }
//    }
//}
