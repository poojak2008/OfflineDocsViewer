//
//  DocumentListTableViewCell.swift
//  OfflineDocsViewer
//
//  Created by pooja kamble on 17/12/25.
//

import UIKit

class DocumentListTableViewCell: UITableViewCell {

    
    @IBOutlet weak var cardview: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    
    @IBOutlet weak var lockImage: UIImageView!
    @IBOutlet weak var typeLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        cardview.layer.cornerRadius = 8
        setUI()
    }

    private func setUI(){
        lockImage.image = UIImage(systemName: "lock.fill")
        selectionStyle = .none
        lockImage.image = lockImage.image?.withRenderingMode(.alwaysTemplate)
        lockImage.tintColor = .systemRed
    }
    func configure(with document: Document) {
            titleLabel.text = document.title
            typeLabel.text = document.type.rawValue
            lockImage.isHidden = !document.isRestricted
            
        titleLabel.font = .systemFont(ofSize: 17, weight: .semibold)
            typeLabel.textColor = .white
            typeLabel.layer.cornerRadius = 6
            typeLabel.clipsToBounds = true
            typeLabel.textAlignment = .center

            switch document.type {
            case .pdf:
                typeLabel.backgroundColor = .systemRed
            case .web:
                typeLabel.backgroundColor = .systemBlue
            }
        }
    
}
