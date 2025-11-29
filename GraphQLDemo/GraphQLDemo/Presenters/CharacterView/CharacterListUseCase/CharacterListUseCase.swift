//
//  CharacterListUseCase.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

import Foundation

protocol CharacterListUseCaseProtocol {
    func getCharacterList(page: Int?) async throws -> [Character]
}

class CharacterListUseCase: CharacterListUseCaseProtocol {
    
    let characterListRepository: CharacterListRepositoryProtocol
    
    init(characterListRepository: CharacterListRepositoryProtocol) {
        self.characterListRepository = characterListRepository
    }
    
    func getCharacterList(page: Int?) async throws -> [Character] {
        let characterDTOs = try await characterListRepository.getCharacters(page: page)
        return characterDTOs.map { $0.toDomain() }
    }
}

