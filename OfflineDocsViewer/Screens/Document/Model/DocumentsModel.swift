//
//  Documents.swift
//  OfflineDocsViewer
//
//  Created by pooja kamble on 16/12/25.
//

import Foundation

struct Document: Codable {
    let id : Int
    let title : String
    let type : DocumentType
    let url : String
    let isRestricted : Bool
}


enum DocumentType : String, Codable {
    case pdf = "PDF"
    case web = "WEB"
}
