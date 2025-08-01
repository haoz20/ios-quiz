//
//  TransactionCell.swift
//  Quiz
//
//  Created by Swan Htet Aung on 26/7/25.
//

import UIKit

class TransactionCell: UITableViewCell {
    @IBOutlet weak var emoji: UILabel!
    @IBOutlet weak var name: UILabel!
    @IBOutlet weak var amount: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(transaction: Transaction) {
        name.text = transaction.name
        emoji.text = transaction.emoji
        switch transaction.type {
        case .income:
            amount.text = "+" + String(transaction.amount)
            break
        case .expense:
            amount.text = "-" + String(transaction.amount)
        }
    }

}
