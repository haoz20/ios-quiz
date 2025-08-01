//
//  AddTransactionViewController.swift
//  Quiz
//
//  Created by Swan Htet Aung on 26/7/25.
//

import UIKit

class AddTransactionViewController: UIViewController {
    

    @IBOutlet weak var nameTF: UITextField!
    @IBOutlet weak var emojiTF: UITextField!
    @IBOutlet weak var amountTF: UITextField!
    @IBOutlet weak var typeSelection: UISegmentedControl!
    @IBOutlet weak var addButton: UIButton!
    
    var onSave: ((Transaction) -> Void)?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "New Transaction"

        // Do any additional setup after loading the view.
    }
    @IBAction func textFieldChangeWith(_ sender: UITextField) {
        addButton.isEnabled = nameTF.hasText &&
        emojiTF.hasText &&
        amountTF.hasText
    }

    @IBAction func addNewTransaction(_ sender: Any) {
        let name = nameTF.text ?? ""
        let emoji = emojiTF.text ?? ""
        let amount = amountTF.text ?? "0"
        var type = TransactionType.expense
        if typeSelection.selectedSegmentIndex == 0 {
            type = TransactionType.expense
        } else if typeSelection.selectedSegmentIndex == 1 {
            type = TransactionType.income
        }
        
        let transaction = Transaction(name: name, emoji: emoji, amount: Int(amount) ?? 0, type: type)
        onSave?(transaction)
        navigationController?.popViewController(animated: true)
        
    }
    

}
