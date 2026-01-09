//
//  User.swift
//  Wedding
//
//  Created by Thomas Huynh on 1/5/26.
//

import Foundation

struct User: Identifiable, Codable {
    let id: UUID
    let name: String
    let groupID: String
}
