//
//  APIErrors.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

import Foundation

enum APIError: Error {
    case noInternet
    case invalidURL
    case invalidResponse
    case timeOut
    case noError
    case fileNotFound
    case graphQLError(String)
}

extension APIError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .noInternet:
            return ErrorMessage.noInternet.rawValue
        case .invalidURL:
            return ErrorMessage.invalidURL.rawValue
        case .invalidResponse:
            return ErrorMessage.invalidResponse.rawValue
        case .noError:
            return ErrorMessage.noError.rawValue
        case .timeOut:
            return ErrorMessage.requestTimeOut.rawValue
        case .fileNotFound:
            return ErrorMessage.fileNotFound.rawValue
        case .graphQLError(let message):
            return message.isEmpty ? ErrorMessage.graphQLError.rawValue : message
        }
    }
}

