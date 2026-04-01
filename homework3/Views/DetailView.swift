import SwiftUI

struct DetailView: View {
    let character: Character

    var body: some View {
        VStack(spacing: 20) {
            if let uiImage = loadImage(from: character.image) {
                Image(uiImage: uiImage)
                    .resizable()
                    .frame(width: 200, height: 200)
                } else {
                    ProgressView()
                        .frame(width: 200, height: 200)
                }

            Text(character.name)
                .font(.largeTitle)

            Text("Status: \(character.status)")
            Text("Species: \(character.species)")

            Link("View API Website",
                 destination: URL(string: "https://rickandmortyapi.com")!)
        }
        .padding()
    }
}


// Using mock data here so the Preview View loads faster. 
struct DetailView_Previews: PreviewProvider {
    static var previews: some View {
        DetailView(character: Character(
            id: 1,
            name: "Rick Sanchez",
            status: "Alive",
            species: "Human",
            image: "https://rickandmortyapi.com/api/character/avatar/1.jpeg"
        ))
    }
}