import SwiftUI
import UniformTypeIdentifiers

struct PetData: Codable {
    var pets: [String]
}

extension UTType {
    static let petPackage = UTType(exportedAs: "com.example.pet")
}


struct SampleDocumentPetsDocument: FileDocument {
    var petData: PetData
    
    init() {
        self.petData = PetData(pets: ["Dog", "Cat", "Parrot", "Hamster", "Rabbit"])
    }
    
    static let readableContentTypes = [UTType.petPackage]
    
    init(configuration: ReadConfiguration) throws {
        let fileWrapper = configuration.file
        guard let data = fileWrapper.fileWrappers?["allPets.json"]?.regularFileContents,
              let decoded = try? JSONDecoder().decode(PetData.self, from: data)
        else {
            throw CocoaError(.fileReadCorruptFile)
        }
        self.petData = decoded
    }
    
    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        let data = try JSONEncoder().encode(petData)
        let jsonFileWrapper = FileWrapper(regularFileWithContents: data)
        let directoryWrapper = FileWrapper(directoryWithFileWrappers: ["allPets.json": jsonFileWrapper])
        return directoryWrapper
    }
}