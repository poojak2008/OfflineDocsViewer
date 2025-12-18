//
//  SessionService.swift
//  OfflineDocsViewer
//
//  Created by pooja kamble on 16/12/25.
//

import Foundation

class SessionService {
    static let shared = SessionService()
    private let userDefaults = UserDefaults.standard
    private let sessionKey = "isLoggedIn"
    
    private init() {}
    
    func isLoggedIn() -> Bool {
        return userDefaults.bool(forKey: sessionKey)
    }
    
    func saveSession() {
        userDefaults.set(true, forKey: sessionKey)
    }
    
    func clearSession() {
        userDefaults.removeObject(forKey: sessionKey)
    }
    
}
