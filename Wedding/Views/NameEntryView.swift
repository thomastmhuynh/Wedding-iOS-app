//
//  NameEntryView.swift
//  Wedding
//
//  Created by Thomas Huynh on 1/5/26.
//

import SwiftUI

struct NameEntryView: View {
    @EnvironmentObject var session: Session
    @State private var name = ""
    @State private var matches: [User] = []
    @State private var navigateToCanvas = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20){
                Text("Enter Your Name")
                    .font(.largeTitle)
                    .bold()
                
                TextField("Start typing...", text: $name)
                    .textFieldStyle(.roundedBorder)
                    .onChange(of: name) { oldValue, newValue in
                        matches = sampleUsers.filter {
                            $0.name.lowercased().hasPrefix(newValue.lowercased())
                        }
                    }
                List(matches) { user in
                    Button {
                        session.currentUser = user
                        session.groupId = user.groupID
                        navigateToCanvas = true
                    } label: {
                        Text(user.name)
                    }
                }
                .frame(maxHeight: 300)
                
                .navigationDestination(isPresented: $navigateToCanvas) {
                    CanvasSelectionView()
                }
            }
            .padding()
        }
    }
}

