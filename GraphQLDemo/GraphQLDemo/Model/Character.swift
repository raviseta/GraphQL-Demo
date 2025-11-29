//
//  Character.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

import Foundation

// MARK: - Domain Model
struct Character: Identifiable {
    let id: String
    let name: String
    let status: String
    let species: String
    let type: String?
    let gender: String
    let image: String?
    let location: String?
}

// MARK: - DTO (Data Transfer Object) for GraphQL Response
struct CharacterDTO {
    let id: String
    let name: String
    let status: String
    let species: String
    let type: String?
    let gender: String
    let image: String?
    let location: LocationDTO?
    
    struct LocationDTO {
        let name: String?
    }
    
    func toDomain() -> Character {
        Character(
            id: id,
            name: name,
            status: status,
            species: species,
            type: type,
            gender: gender,
            image: image,
            location: location?.name
        )
    }
}

