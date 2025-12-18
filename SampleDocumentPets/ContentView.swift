import SwiftUI

struct ContentView: View {
    @Binding var document: SampleDocumentPetsDocument
    
    var body: some View {
        Form {
            Section(header: Text("Pet Names")) {
                ForEach(0..<document.petData.pets.count, id: \.self) { index in
                    TextField("Pet Name", text: $document.petData.pets[index])
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView(document: .constant(SampleDocumentPetsDocument()))
}