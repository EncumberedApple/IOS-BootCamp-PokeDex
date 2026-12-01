//
//  PokemonListView.swift
//  Pokédex list: 50 Pokémon on launch, an arrow at the bottom loads the next 50.
//  Each row shows the sprite, then the name, then the number.
//

import SwiftUI

struct PokemonListView: View {
    @State private var entries: [PokemonEntry] = []
    @State private var offset = 0
    @State private var isLoading = false
    @State private var errorMessage: String?
    @Binding var Startoffset: Int 
    @Binding var pageSize: Int

    var body: some View {
        VStack{
            NavigationStack{
                List {
                    ForEach(entries) { entry in
                        NavigationLink{PokemonDetailView(entry: entry)}
                    label: {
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
                    }
                .scrollContentBackground(.hidden)
                .background(Color.red)
                .task(id: [Startoffset, pageSize]) {
                    entries = []
                    if Startoffset < 0 {
                        offset = 0
                    }
                    else { offset = Startoffset}
                    await loadNextPage()

                }
                }
            }
        }

    private func loadNextPage() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let list = try await APICall.fetchPokemonList(limit: pageSize, offset: offset)

            let newEntries = list.results.enumerated()
                .map { index, item in
                    PokemonEntry(id: offset + index + 1, name: item.name)
                }

            entries.append(contentsOf: newEntries)
            offset += pageSize
            } catch {
            errorMessage = "Couldn't load Pokémon. Tap the arrow to retry."
            print("Error:", error)
        }
    }
}

struct PokemonView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
