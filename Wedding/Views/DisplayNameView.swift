import SwiftUI
import SwiftData

struct CanvasListView: View {
    private var canvasArea: CanvasArea
    
    init(canvasArea: CanvasArea) {
        self.canvasArea = canvasArea
    }
    
    var body: some View {
        VStack{
            Text(canvasArea.title)
            Text(canvasArea.groupID)
            Text(canvasArea.drawingData.hashValue.description)
        }
    }
}
