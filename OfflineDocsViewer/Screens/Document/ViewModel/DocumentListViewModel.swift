//
//  DocumentListViewModel.swift
//  OfflineDocsViewer
//
//  Created by pooja kamble on 17/12/25.
//

import Foundation

class DocumentListViewModel {
    
    var documents : [Document] = []
    private var filterDocument: [Document] = []
    
    
    func loadDocuments(){
        guard let url = Bundle.main.url(forResource: "documents", withExtension: "json"),
              let data = try? Data(contentsOf: url)
        else {
            print("Failed to load Json file")
            return
        }
        
        do {
            documents = try JSONDecoder().decode([Document].self, from: data)
            filterDocument = documents
        } catch {
            print("JSON Decoding error", error)
        }
    }
    
    func filter(by text : String){
        if text.isEmpty {
            filterDocument = documents
        } else {
            filterDocument = documents.filter{
                $0.title.lowercased().contains(text.lowercased())
            }
        }
    }
    
    func document(at index: Int) -> Document {
        return filterDocument[index]
    }
    var count: Int{
        return filterDocument.count
    }
    
}
