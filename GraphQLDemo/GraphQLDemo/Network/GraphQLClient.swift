//
//  GraphQLClient.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

import Foundation

protocol GraphQLClientProtocol {
    func fetch<Query: GraphQLQueryProtocol>(query: Query) async throws -> Query.ResponseType
}

// MARK: - GraphQL Query Protocol
protocol GraphQLQueryProtocol {
    associatedtype ResponseType: Decodable
    var query: String { get }
    var variables: [String: Any]? { get }
    var operationName: String { get }
}


// MARK: - GraphQL Client
class GraphQLClient: GraphQLClientProtocol {
    static let shared = GraphQLClient()
    
    private let baseURL: URL
    private let session: URLSession
    
    private init() {
        // Using Rick and Morty GraphQL API as an example
        // Replace with your GraphQL endpoint
        self.baseURL = URL(string: "https://rickandmortyapi.com/graphql")!
        self.session = URLSession(configuration: .default)
    }
    
    func fetch<Query: GraphQLQueryProtocol>(query: Query) async throws -> Query.ResponseType {
        guard Reachability.isConnectedToNetwork() else {
            throw APIError.noInternet
        }
        
        var request = URLRequest(url: baseURL)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        // Manual encoding for GraphQL request
        var bodyDict: [String: Any] = ["query": query.query]
        if let variables = query.variables {
            bodyDict["variables"] = variables
        }
        if !query.operationName.isEmpty {
            bodyDict["operationName"] = query.operationName
        }
        request.httpBody = try JSONSerialization.data(withJSONObject: bodyDict)
        
        #if DEBUG
        print("🌐 GraphQL Request: \(query.operationName)")
        if let variables = query.variables {
            print("📦 Variables: \(variables)")
        }
        #endif
        
        let (data, response) = try await session.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw APIError.invalidResponse
        }
        
        // Parse GraphQL response
        let graphQLResponse = try JSONDecoder().decode(GraphQLResponse<Query.ResponseType>.self, from: data)
        
        if let errors = graphQLResponse.errors, !errors.isEmpty {
            let errorMessage = errors.map { $0.message }.joined(separator: ", ")
            throw APIError.graphQLError(errorMessage)
        }
        
        guard let responseData = graphQLResponse.data else {
            throw APIError.invalidResponse
        }
        
        return responseData
    }
}

// MARK: - GraphQL Response
struct GraphQLResponse<T: Decodable>: Decodable {
    let data: T?
    let errors: [GraphQLError]?
}

struct GraphQLError: Decodable {
    let message: String
    let locations: [Location]?
    let path: [String]?
    
    struct Location: Decodable {
        let line: Int
        let column: Int
    }
}

