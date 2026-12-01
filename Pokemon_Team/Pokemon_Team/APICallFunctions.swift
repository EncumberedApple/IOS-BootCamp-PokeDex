//
//  APICallFunctions.swift
//  Pokemon_Team
//
//  Created by Eric on 11/29/26.
//

import Foundation

final class APICall{
    static func fetchPokemon(name: String) async throws -> Pokemon {
        guard let url = URL(string: "https://pokeapi.co/api/v2/pokemon/\(name)") else {
            throw URLError(.badURL)
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        
        if let http = response as? HTTPURLResponse, http.statusCode != 200 {
            throw URLError(.badServerResponse)
        }
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(Pokemon.self, from: data)
            }
    
    static func fetchMove(name: String) async throws -> MoveDetail {
        guard let url = URL(string: "https://pokeapi.co/api/v2/move/\(name)") else {
            throw URLError(.badURL)
    }
        let (data, response) = try await URLSession.shared.data(from: url)
        
        if let http = response as? HTTPURLResponse, http.statusCode != 200 {
            throw URLError(.badServerResponse)
        }
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(MoveDetail.self, from: data)
            }
    
    static func fetchPokemonList(limit: Int, offset: Int ) async throws -> PokemonList{
        guard let url = URL(string: "https://pokeapi.co/api/v2/pokemon?limit=\(limit)&offset=\(offset)") else {
            throw URLError(.badURL)
    }
        let (data, response) = try await URLSession.shared.data(from: url)
        
        if let http = response as? HTTPURLResponse, http.statusCode != 200 {
            throw URLError(.badServerResponse)
        }
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(PokemonList.self, from: data)
        }



 }

