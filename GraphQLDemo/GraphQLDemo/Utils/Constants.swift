//
//  Constants.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

let applicationName = "GraphQL Demo"

enum ErrorMessage: String {
    case invalidURL = "Invalid URL."
    case noInternet = "Internet not Available."
    case invalidResponse = "Invalid Response."
    case requestTimeOut = "Request time out."
    case noError = "No Error."
    case fileNotFound = "Unable to find file."
    case unknownError = "Unknown error."
    case emptyState = "No data available."
    case graphQLError = "GraphQL request failed."
}

enum ErrorDomain: String {
    case APIDomain = "API"
    case GraphQLDomain = "GraphQL"
}

enum ResponseCode: Int {
    case success = 200
}

