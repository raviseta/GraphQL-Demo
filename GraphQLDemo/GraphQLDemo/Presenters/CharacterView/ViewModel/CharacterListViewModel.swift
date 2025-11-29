//
//  CharacterListViewModel.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

import Foundation
import Combine

class CharacterListViewModel: ObservableObject {
    
    @Published var errorMessage: String?
    @Published var characters: [Character] = []
    @Published var isLoading: Bool = false
    @Published var alertToDisplay: AlertData?
    
    let characterListUseCase: CharacterListUseCaseProtocol
    
    init(characterListUseCase: CharacterListUseCaseProtocol) {
        self.characterListUseCase = characterListUseCase
    }
    
    func getCharacterData(page: Int? = nil) {
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let response = try await characterListUseCase.getCharacterList(page: page)
                await MainActor.run {
                    if page == nil || page == 1 {
                        self.characters = response
                    } else {
                        self.characters.append(contentsOf: response)
                    }
                    self.isLoading = false
                }
            } catch {
                await MainActor.run {
                    self.errorMessage = error.localizedDescription
                    self.alertToDisplay = AlertData(error: error)
                    self.isLoading = false
                }
            }
        }
    }
}

