//
//  WeddingApp.swift
//  Wedding
//
//  Created by Thomas Huynh on 1/5/26.
//

import SwiftUI
import SwiftData

@main
struct WeddingApp: App {
    @StateObject var session: Session = Session()
    
    var body: some Scene {
        WindowGroup {
            NameEntryView()
                
//            DrawingView()
                .modelContainer(for: [
                    CanvasArea.self
                ])
                .environmentObject(session)
        }
        
    }
}
