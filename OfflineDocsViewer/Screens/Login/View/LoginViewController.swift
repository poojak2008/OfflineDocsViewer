//
//  LoginViewController.swift
//  OfflineDocsViewer
//
//  Created by pooja kamble on 16/12/25.
//

import UIKit

class LoginViewController: UIViewController {

    
    @IBOutlet weak var bigcard: UIView!
    @IBOutlet weak var cardView: UIView!
    
    @IBOutlet weak var usernameTextField: UITextField!
    
    @IBOutlet weak var paswordTextField: UITextField!

    
    @IBOutlet weak var logInbtn: UIButton!
    
    let viewModel = LoginViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
                setupUI()
        
        bigcard.layer.cornerRadius = 15
        logInbtn.layer.cornerRadius = 8
       
    }
    func setupUI() {
            cardView.layer.cornerRadius = 12
            cardView.layer.shadowOpacity = 0.15
            cardView.layer.shadowRadius = 8
            cardView.layer.shadowOffset = CGSize(width: 0, height: 4)
        }

    @IBAction func logInbtn(_ sender: Any) {
        login()
    }
    

}

extension LoginViewController {
    func login() {
        guard let username = usernameTextField.text,
              let password = paswordTextField.text else {
            return
        }
        let isSucess = viewModel.login(username: username, password: password)
        
        if isSucess {
            navigateToDocumentList()
        }
        else {
            showAlert()
            
        }
    }
        
    func navigateToDocumentList(){
         let documentViewController = storyboard?.instantiateViewController(withIdentifier: "DocumentListViewController") as? DocumentListViewController
            
             documentViewController?.modalPresentationStyle = .fullScreen
         let navController = UINavigationController(rootViewController: documentViewController!)
             navController.modalPresentationStyle = .fullScreen
             present(navController, animated: true)
            
        }
        
    func showAlert(){
        let alert = UIAlertController(title: "Login Failed",
                                      message: "Invalid username or password",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
}
