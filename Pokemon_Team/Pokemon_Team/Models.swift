//
//  Models.swift
//  Pokemon_Team
//
//  Created by Eric on 11/28/26.
//

import SwiftUI

struct Pokemon: Codable, Hashable, Identifiable{
    let id: Int
    let name: String
    let height: Int
    let weight: Int
    let types: [PokemonType]
    let abilities: [PokemonAbility]
    let moves: [PokemonMoveEntry]
    let sprites: PokemonSprites
    let stats: [PokemonStat]
}

struct PokemonAbility: Codable, Hashable {
    let isHidden: Bool
    let slot: Int
    let ability: NamedAPIResource
}
struct PokemonType: Codable, Hashable{
    let slot: Int
    let type: NamedAPIResource
}

struct NamedAPIResource: Codable, Hashable {
    let name: String
    let url: String
}


struct PokemonSprites: Codable, Hashable {
    let frontDefault: String?
    let frontShiny: String?
    let backDefault: String?
}
    
struct MoveDetail: Codable, Identifiable, Hashable {
    let id: Int
    let name: String
    let accuracy: Int?
    let power: Int?
    let pp: Int?
    let priority: Int
    let type: NamedAPIResource
    let damageClass: NamedAPIResource
}

struct PokemonStat: Codable, Hashable {
    let baseStat: Int
    let effort: Int
    let stat: NamedAPIResource
}

struct PokemonMoveEntry: Codable, Hashable {
    let move: NamedAPIResource
}

struct PokemonList: Codable, Hashable{
    let count: Int
    let next: String?
    let previous: String?
    let results: [NamedAPIResource]
}

struct PokemonEntry: Identifiable {
    let id: Int      
    let name: String

    var spriteURL: URL? {
        URL(string: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/\(id).png")
    }
}
