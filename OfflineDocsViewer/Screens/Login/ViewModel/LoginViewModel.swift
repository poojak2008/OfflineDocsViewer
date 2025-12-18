//
//  LoginViewModel.swift
//  OfflineDocsViewer
//
//  Created by pooja kamble on 16/12/25.
//

import Foundation


class LoginViewModel {
    let validUserName = "user@company.com"
    let validPassword = "User@123"
    
    func login(username: String, password: String) -> Bool{
        if username == validUserName && password == validPassword{
            SessionService.shared.saveSession()
            return true
        }
        return false
        
    }
    
    func isLoggedIn() -> Bool {
        return SessionService.shared.isLoggedIn()
    }
}
