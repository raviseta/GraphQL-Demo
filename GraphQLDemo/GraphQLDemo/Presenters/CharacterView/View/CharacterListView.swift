//
//  CharacterListView.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

import SwiftUI

struct CharacterListView: View {
    
    @StateObject var viewModel: CharacterListViewModel
    
    var body: some View {
        NavigationStack {
            VStack {
                if viewModel.isLoading && viewModel.characters.isEmpty {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if viewModel.characters.isEmpty {
                    emptyStateView
                } else {
                    characterList
                }
            }
            .navigationTitle("Characters")
            .alert(for: $viewModel.alertToDisplay)
            .onAppear {
                if viewModel.characters.isEmpty {
                    viewModel.getCharacterData()
                }
            }
            .refreshable {
                viewModel.getCharacterData()
            }
        }
    }
    
    @ViewBuilder
    var characterList: some View {
        List(viewModel.characters) { character in
            CharacterListItem(character: character)
                .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
        }
        .listStyle(.plain)
    }
    
    @ViewBuilder
    var emptyStateView: some View {
        VStack(spacing: 16) {
            Image(systemName: "person.3.fill")
                .font(.system(size: 64))
                .foregroundColor(.gray)
            Text("No Characters")
                .font(.title2)
                .fontWeight(.semibold)
            Text(ErrorMessage.emptyState.rawValue)
                .font(.body)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    CharacterListView(
        viewModel: CharacterListViewModel(
            characterListUseCase: CharacterListUseCase(
                characterListRepository: CharacterListRepository(
                    graphQLClient: GraphQLClient.shared
                )
            )
        )
    )
}

