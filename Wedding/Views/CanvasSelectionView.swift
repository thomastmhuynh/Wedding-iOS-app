//
//  CanvasSelectionView.swift
//  Wedding
//
//  Created by Thomas Huynh on 1/5/26.
//

import SwiftUI
import SwiftData

struct CanvasSelectionView: View {
    @EnvironmentObject var session: Session
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \CanvasArea.title) private var canvasAreas: [CanvasArea]
    
    var body: some View {
        let filteredCanvases = canvasAreas.first(where: {
            $0.groupID == session.groupId
        }) ?? CanvasArea.init(title: "New Canvas", groupID: "None")
        DrawingScreen(canvasArea: filteredCanvases)
        
        .task {
            if  canvasAreas.isEmpty {
                CanvasArea.insertSampleData(modelContext: modelContext)
            }
        }
    }
}
