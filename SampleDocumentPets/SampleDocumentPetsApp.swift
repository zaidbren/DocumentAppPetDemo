//
//  SampleDocumentPetsApp.swift
//  SampleDocumentPets
//
//  Created by Lisa on 17/12/25.
//

import SwiftUI

import UniformTypeIdentifiers


@main
struct SampleDocumentPetsApp: App {
    var body: some Scene {
        DocumentGroup(newDocument: SampleDocumentPetsDocument()) { file in
            ContentView(document: file.$document)
        }
    }
}