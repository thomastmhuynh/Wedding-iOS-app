//
//  SampleData.swift
//  Wedding
//
//  Created by Thomas Huynh on 1/5/26.
//

import Foundation

let sampleUsers: [User] = [
    User(id: UUID(), name: "Alice Nguyen", groupID: "giuse"),
    User(id: UUID(), name: "Bob Tran", groupID: "hoanca"),
    User(id: UUID(), name: "Charlie Le", groupID: "hoanca"),
    User(id: UUID(), name: "David Huynh", groupID: "giuse"),
]

let sampleCanvases: [CanvasArea] = [
    CanvasArea(id: UUID(), title: "Friend", groupID: "A"),
    CanvasArea(id: UUID(), title: "Family", groupID: "B"),
]
