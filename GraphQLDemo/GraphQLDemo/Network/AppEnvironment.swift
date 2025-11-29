//
//  AppEnvironment.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

import Foundation

enum EnvironmentType {
    case production
    case development
}

class AppEnvironment {
    static let shared = AppEnvironment()
    var environmentType: EnvironmentType = .production
}

