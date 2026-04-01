//
//  ContentView.swift
//  homework3
//
//  Created by Backup on 4/1/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var vm = CharacterViewModel()

    var body: some View {
        NavigationView {
            List(vm.characters) { character in
                NavigationLink(destination: DetailView(character: character)) {
                    HStack {
                        if let uiImage = loadImage(from: character.image) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .frame(width: 50, height: 50)
                        } else {
                            ProgressView()
                                .frame(width: 50, height: 50)
                        }
                    
                        VStack(alignment: .leading) {
                            Text(character.name)
                                .font(.headline)
                            Text(character.species)
                                .font(.subheadline)
                        }
                    }
                }
            }
            .navigationTitle("Characters")
            .onAppear {
                vm.fetchCharacters()
            }
        }
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
