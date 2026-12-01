//
//  ContentView.swift
//  Pokemon_Team
//
//  Created by Eric on 11/28/26.
//

import SwiftUI

struct ContentView: View {
    @State private var Startoffset: Int = 0
    @State private var pageSize: Int = 50
    var body: some View {
        ZStack{
            Color.red
                .ignoresSafeArea()
            VStack{
                Text("Pokedex")
                    .font(.title)
                    .foregroundColor(.yellow)
                    .bold()
                Button("Load Next 50") {Startoffset += 50}
                    .bold()
                    .padding(10)
                    .foregroundColor(.blue)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color(.white)))
                    .padding(.horizontal, 10)
                
                HStack{
                    Spacer()
                    Stepper("List Size: \(pageSize)", value: $pageSize, in: 0...100, step: 1)
                                   .padding(5)
                }
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color(.cyan)))
                .padding(.horizontal, 10)
                
                
                
                HStack{
                    Spacer()
                    Text("Enter a Pokedex Starting Offset:")
                        .multilineTextAlignment(.leading)
                    TextField("Enter Number", value: $Startoffset, format: .number)
                        .multilineTextAlignment(.leading)
                        .padding(.vertical, 15)
                        .frame(maxWidth: 100, maxHeight: 40)
                }
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color(.cyan)))
                .padding(.horizontal, 10)
                
                PokemonListView(Startoffset: $Startoffset, pageSize: $pageSize)
            }
            }
        }
    }



struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
