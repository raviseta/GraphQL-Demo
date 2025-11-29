//
//  CharacterListRepository.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

import Foundation

protocol CharacterListRepositoryProtocol {
    func getCharacters(page: Int?) async throws -> [CharacterDTO]
}

class CharacterListRepository: CharacterListRepositoryProtocol {
    
    private var graphQLClient: GraphQLClientProtocol
    
    init(graphQLClient: GraphQLClientProtocol) {
        self.graphQLClient = graphQLClient
    }
    
    func getCharacters(page: Int?) async throws -> [CharacterDTO] {
        let query = GetCharactersQuery(page: page)
        let response = try await graphQLClient.fetch(query: query)
        
        // Convert GraphQL response to DTOs
        let characters = response.characters?.results?.compactMap { result -> CharacterDTO? in
            guard let character = result else { return nil }
            return CharacterDTO(
                id: character.id ?? "",
                name: character.name ?? "",
                status: character.status ?? "",
                species: character.species ?? "",
                type: character.type,
                gender: character.gender ?? "",
                image: character.image,
                location: character.location.map { CharacterDTO.LocationDTO(name: $0.name) }
            )
        } ?? []
        
        return characters
    }
}

