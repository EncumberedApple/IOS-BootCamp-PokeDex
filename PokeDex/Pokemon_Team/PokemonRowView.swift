//
//  PokemonRowView.swift
//  Pokemon_Team
//
//  Created by Eric on 12/1/26.
//

import SwiftUI

struct PokemonRowView: View{
    let entry: PokemonEntry
    var body: some View{
        HStack(spacing: 12) {
            AsyncImage(url: entry.spriteURL) { image in
                image.resizable().scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 56, height: 56)
            
            Text(entry.name.capitalized)
                .font(.headline)
            
            Spacer()
            
            Text(String(format: "#%03d", entry.id))
                .foregroundColor(.secondary)
        }

    }
}
