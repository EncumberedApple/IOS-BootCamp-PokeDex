//
//  PokemonDetailView.swift
//  Pokemon_Team
//
//  Created by Eric on 11/29/26.
//

import SwiftUI

struct PokemonDetailView: View {
    let entry: PokemonEntry
    @State private var pokemon: Pokemon?
    @State private var errorMessage: String?

    var body: some View{
        ScrollView{
            ZStack{
                Color.red
                    .ignoresSafeArea()
                VStack{
                    VStack{
                    AsyncImage(url: entry.spriteURL) {image in
                        image
                            .resizable()
                            .scaledToFill()
                            .padding(.top, 20)
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 150, height: 150, alignment: .top)
                    
                    HStack{
                        ForEach(pokemon?.types ?? [], id: \.self) { type in
                            let actualType = type.type.name
                            let color: Color = typeColor(actualType)
                            Text("\(type.type.name.capitalized)")
                                .padding(5)
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(color))
                                .padding(.horizontal, 10)
                        }
                        }
                    }
                    .padding(10)
                    .background{RoundedRectangle(cornerRadius: 16)
                            .fill(.white)
                            .ignoresSafeArea()
                            .padding(.top, 20)}
                    
                HStack{
                    VStack{
                        Text("Abilities:")
                        ForEach(pokemon?.abilities ?? [], id: \.self) {ability in
                            Text("\(ability.ability.name.capitalized)")
                                .font(.title)
                            }
                        }
                        .padding(30)
                        .background{RoundedRectangle(cornerRadius: 16)
                            .fill(.white)
                            .padding()}
                    VStack{
                        Text("Height: \((Double(pokemon?.height ?? -1)/10), specifier: "%.2f")")
                            .padding(10)
                            .background{RoundedRectangle(cornerRadius: 16)
                                    .fill(.white)
                                .ignoresSafeArea()}
                        Text("Weight: \((Double(pokemon?.weight ?? -1)/10), specifier: "%.2f")")
                            .padding(10)
                            .background{RoundedRectangle(cornerRadius: 16)
                                    .fill(.white)
                                .ignoresSafeArea()}
                    }
              
                    }
                    
                    VStack{
                        Text("Stats")
                            .font(.title)
                        ForEach(pokemon?.stats ?? [], id: \.self) {stat in
                            Text("\(stat.stat.name.capitalized): \(stat.baseStat)")
                                .padding(.bottom, 10)
                        }
                    }
                    .padding(30)
                    .background{RoundedRectangle(cornerRadius: 16)
                        .fill(.white)
                        .padding()}

                    VStack{
                        HStack{
                            Spacer()
                            Text("Moves")
                                .font(.title)
                            Spacer()
                        }
                        ForEach(pokemon?.moves ?? [], id: \.self) {move in
                            Text("\(move.move.name)")
                                .padding(.bottom, 10)
                        }
                    }
                    .padding(30)
                    .background{RoundedRectangle(cornerRadius: 16)
                        .fill(.white)
                        .padding()}
                    }
                }
                .navigationTitle(entry.name.capitalized)
                .task {do{
                    pokemon = try await APICall.fetchPokemon(name: entry.name)
                } catch  {
                    errorMessage = "Couldn't load \(entry.name)"
                    print("Error:", error)
                }
                }
            }
        }
    }
    private func typeColor(_ typeName: String) -> Color {
        switch typeName {
        case "normal":
            return .gray
        case "fire":
            return .red
        case "water":
            return .blue
        case "electric":
            return .yellow
        case "grass", "bug":
            return .green
        case "ice", "flying":
            return .teal
        case "fighting":
            return .orange
        case "poison", "dragon", "psychic", "ghost":
            return .purple
        case "ground", "rock":
            return .brown
        case "dark", "steel":
            return .gray
        case "fairy":
            return .pink
        default:
            return .gray
        }
    }


struct PokemonDetailView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
