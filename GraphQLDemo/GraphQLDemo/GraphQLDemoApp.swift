//
//  GraphQLDemoApp.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

import SwiftUI

@main
struct GraphQLDemoApp: App {
    var body: some Scene {
        WindowGroup {
            let coordinator = CharacterCoordinatorImpl()
            coordinator.start()
        }
    }
}
