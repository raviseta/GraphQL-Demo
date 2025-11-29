//
//  GetCharactersQuery.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

import Foundation

// MARK: - Query Definition
struct GetCharactersQuery: GraphQLQueryProtocol {
    typealias ResponseType = GetCharactersResponse
    
    let page: Int?
    
    var query: String {
        """
        query GetCharacters($page: Int) {
          characters(page: $page) {
            info {
              count
              pages
              next
              prev
            }
            results {
              id
              name
              status
              species
              type
              image
            }
          }
        }
        """
    }
    
    var variables: [String: Any]? {
        var vars: [String: Any] = [:]
        if let page = page {
            vars["page"] = page
        }
        return vars.isEmpty ? nil : vars
    }
    
    var operationName: String {
        "GetCharacters"
    }
}

// MARK: - Response Models
struct GetCharactersResponse: Decodable {
    let characters: CharactersData?
}

struct CharactersData: Decodable {
    let info: InfoData?
    let results: [CharacterResult?]?
}

struct InfoData: Decodable {
    let count: Int?
    let pages: Int?
    let next: Int?
    let prev: Int?
}

struct CharacterResult: Decodable {
    let id: String?
    let name: String?
    let status: String?
    let species: String?
    let type: String?
    let gender: String?
    let image: String?
    let location: LocationData?
}

struct LocationData: Decodable {
    let name: String?
}

