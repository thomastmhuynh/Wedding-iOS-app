//
//  Data+CanvasArea.swift
//  Wedding
//
//  Created by Thomas Huynh on 1/7/26.
//
import SwiftUI
import PencilKit
import SwiftData

extension CanvasArea {
    static let caDoanGiuse: CanvasArea = .init(title: "Ca đoàn Giuse", groupID: "giuse")
    static let caDoanHoanCa: CanvasArea = .init(title: "Ca đoàn Hoan Ca", groupID: "hoanca")
    
    static func insertSampleData(modelContext: ModelContext){
        modelContext.insert(caDoanGiuse)
        modelContext.insert(caDoanHoanCa)
    }
}

