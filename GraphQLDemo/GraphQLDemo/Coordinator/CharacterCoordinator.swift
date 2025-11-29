//
//  CharacterCoordinator.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

import SwiftUI

protocol CharacterCoordinator {
    associatedtype ContentView: View
    func start() -> ContentView
}

class CharacterCoordinatorImpl: CharacterCoordinator {
    
    func start() -> some View {
        let graphQLClient = GraphQLClient.shared
        let characterRepository = CharacterListRepository(graphQLClient: graphQLClient)
        let characterListUseCase = CharacterListUseCase(characterListRepository: characterRepository)
        let characterListViewModel = CharacterListViewModel(characterListUseCase: characterListUseCase)
        let characterListView = CharacterListView(viewModel: characterListViewModel)
        return characterListView
    }
}

