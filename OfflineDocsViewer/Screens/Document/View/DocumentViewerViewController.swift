//
//  DocumentViewerViewController.swift
//  OfflineDocsViewer
//
//  Created by pooja kamble on 17/12/25.
//

import UIKit
import PDFKit
import WebKit

enum ViewType {
    case pdf(name : String)
    case web(url: String)
}

class DocumentViewerViewController: UIViewController {
    
    var titleText : String!
    var viewerType : ViewType!
    
    private let loader = UIActivityIndicatorView(style: .large)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = titleText
        setUpLoader()
        loadContent()

        
    }
    
    private func setUpLoader() {
            loader.translatesAutoresizingMaskIntoConstraints = false
            loader.hidesWhenStopped = true
        loader.color = .gray
            view.addSubview(loader)
            NSLayoutConstraint.activate([
                loader.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                loader.centerYAnchor.constraint(equalTo: view.centerYAnchor)
            ])
            loader.startAnimating()
        }
    
    private func loadContent(){
       
        switch viewerType {
        case .pdf(let name):
            openPDF(name)
        case .web(let url):
            openWeb(url)
        case .none:
            showError()
        }
    }
    
    private func openPDF(_ name: String){
        guard let url = Bundle.main.url(forResource: name, withExtension: "pdf"),
        let document = PDFDocument(url: url) else {
            showError()
            return
        }
        let pdfView = PDFView(frame: view.bounds)
        pdfView.autoScales = true
        pdfView.document = document
        
        view.addSubview(pdfView)
        view.bringSubviewToFront(loader)
        loader.stopAnimating()
        
    }
    private func openWeb(_ urlString: String){
        guard let url = URL(string: urlString) else {
            showError()
            return
        }
        let webView = WKWebView(frame: view.bounds)
            webView.load(URLRequest(url: url))
        webView.navigationDelegate = self
            view.addSubview(webView)
        view.bringSubviewToFront(loader)
       
    }
    private func showError(){
        loader.stopAnimating()
        let alert = UIAlertController(title: "Error",
                                      message: "Unable to load document",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Ok", style: .default))
        present(alert, animated: true)
    }

   
}

extension DocumentViewerViewController: WKNavigationDelegate{
    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
         loader.stopAnimating()
    }
    
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: any Error) {
        showError()
    }
    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        showError()
    }
        
}
