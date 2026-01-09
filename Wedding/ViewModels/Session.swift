//
//  Session.swift
//  Wedding
//
//  Created by Thomas Huynh on 1/5/26.
//

import Foundation
import Combine
import SwiftUI

@MainActor
class Session: ObservableObject {
    @Published var currentUser: User?
    @Published var groupId: String?
}

