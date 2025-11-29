//
//  CharacterListItem.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

import SwiftUI

struct CharacterListItem: View {
    let character: Character
    
    var body: some View {
        HStack(spacing: 12) {
            if let imageURL = character.image, let url = URL(string: imageURL) {
                AsyncImage(url: url) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 60, height: 60)
                .clipShape(Circle())
            } else {
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 60, height: 60)
                    .overlay(
                        Image(systemName: "person.fill")
                            .foregroundColor(.gray)
                    )
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(character.name)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                HStack(spacing: 8) {
                    statusIndicator
                    Text(character.species)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                if let location = character.location {
                    Text(location)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
        }
        .padding(.vertical, 4)
    }
    
    @ViewBuilder
    var statusIndicator: some View {
        Circle()
            .fill(statusColor)
            .frame(width: 8, height: 8)
    }
    
    var statusColor: Color {
        switch character.status.lowercased() {
        case "alive":
            return .green
        case "dead":
            return .red
        default:
            return .gray
        }
    }
}

#Preview {
    CharacterListItem(
        character: Character(
            id: "1",
            name: "Rick Sanchez",
            status: "Alive",
            species: "Human",
            type: nil,
            gender: "Male",
            image: "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
            location: "Citadel of Ricks"
        )
    )
    .padding()
}

