import Foundation
import SwiftData
import PencilKit

@Model
final class CanvasArea {
    // Persisted properties
    var id: UUID
    var title: String
    var groupID: String
    var drawingData: Data

    // Required initializer for @Model types
    init(id: UUID = UUID(), title: String, groupID: String, drawing: PKDrawing = PKDrawing()) {
        self.id = id
        self.title = title
        self.groupID = groupID
        self.drawingData = drawing.dataRepresentation()
    }

    // Computed property to work with PKDrawing in-memory
    var drawing: PKDrawing {
        get {
            // Attempt to decode from stored data; fall back to empty drawing if invalid
            (try? PKDrawing(data: drawingData)) ?? PKDrawing()
        }
        set {
            drawingData = newValue.dataRepresentation()
        }
    }
}
