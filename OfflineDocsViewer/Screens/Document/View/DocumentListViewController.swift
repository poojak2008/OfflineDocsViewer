//
//  DocumentListViewController.swift
//  OfflineDocsViewer
//
//  Created by pooja kamble on 16/12/25.
//

import UIKit

class DocumentListViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var bigCard: UIView!
    
    private let  viewModel = DocumentListViewModel()
    private let searchController = UISearchController(searchResultsController: nil)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bigCard.layer.cornerRadius = 15
        viewModel.loadDocuments()
        setupLogOut()
        setupSearchBar()
        tableView.delegate = self
        tableView.dataSource = self
        registerXIB()
        updateEmptyState()
        
    }
    func registerXIB(){
        let nib = UINib(nibName: "DocumentListTableViewCell", bundle: nil)
        self.tableView.register(nib, forCellReuseIdentifier: "DocumentCell")
    }
    func setupLogOut() {
            let logoutButton = UIBarButtonItem(
                title: "Logout",
                style: .plain,
                target: self,
                action: #selector(logout)
            )
        
            logoutButton.tintColor = .white
    
            navigationItem.rightBarButtonItem = logoutButton

    }
      
    func updateEmptyState() {
        if viewModel.count == 0 {
            let label = UILabel()
            label.text = "No documents found"
            label.textAlignment = .center
            label.textColor = .secondaryLabel
            tableView.backgroundView = label
           } else {
            tableView.backgroundView = nil
          }
    }

   
    @objc func logout() {
        let alert = UIAlertController(
            title: "Logout",
            message: "Are you sure you want to logout?",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))

        alert.addAction(UIAlertAction(title: "Logout", style: .destructive) { _ in
            SessionService.shared.clearSession()

            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let loginVC = storyboard.instantiateViewController(
                withIdentifier: "LoginViewController"
            )

            let nav = UINavigationController(rootViewController: loginVC)

            if let sceneDelegate = UIApplication.shared.connectedScenes
                .first?.delegate as? SceneDelegate {
                sceneDelegate.window?.rootViewController = nav
                sceneDelegate.window?.makeKeyAndVisible()
            }
        })

        present(alert, animated: true)
    }
    func setupSearchBar() {
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false

        let searchBar = searchController.searchBar
        searchBar.placeholder = "Search Document"

        let textField = searchBar.searchTextField
        textField.backgroundColor = .white
        textField.textColor = .black
        textField.attributedPlaceholder = NSAttributedString(
            string: "Search Document",
            attributes: [.foregroundColor: UIColor.gray]
        )

        textField.leftView?.tintColor = .gray
        searchBar.tintColor = .white

        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
    }
    private func openDocument(_ document: Document){
        let viewer = DocumentViewerViewController()
        viewer.titleText = document.title
        if document.type == .pdf {
            viewer.viewerType = .pdf(name: document.url)
        }else {
            viewer.viewerType = .web(url: document.url)
        }
        navigationController?.pushViewController(viewer, animated: true)
    }
    private func showRestrictedAlert(for document: Document) {
            let alert = UIAlertController(
                title: "Restricted",
                message: "Do you want to open this restricted document?",
                preferredStyle: .alert
            )

            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
            alert.addAction(UIAlertAction(title: "Open", style: .default) { _ in
                self.openDocument(document)
            })
            present(alert, animated: true)
        }
    

}


extension DocumentListViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.count
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "DocumentCell", for: indexPath) as! DocumentListTableViewCell
        let document = viewModel.document(at: indexPath.row)
        cell.configure(with: document)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let document = viewModel.document(at: indexPath.row)
        tableView.deselectRow(at: indexPath, animated: true)
        
        if document.isRestricted {
            showRestrictedAlert(for: document)
        }
        else {
            openDocument(document)
        }
        
    }
}

extension DocumentListViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120.0
    }
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let label = UILabel()
        label.text = "Documents"
        label.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        label.textColor = .label
        label.backgroundColor = .systemBackground
        label.frame = CGRect(x: 16, y: 0, width: tableView.frame.width, height: 44)
        return label
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 44
    }
}

extension DocumentListViewController : UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        let text = searchController.searchBar.text ?? ""
        viewModel.filter(by: text)
        tableView.reloadData()
        updateEmptyState()
    }
}

