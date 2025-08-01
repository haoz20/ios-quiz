//
//  ViewController.swift
//  Quiz
//
//  Created by Swan Htet Aung on 26/7/25.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var tableView: UITableView!
    
    var transactions: [Transaction] = [
        Transaction(name: "Breakfast at Cafe Amazon", emoji: "🍳", amount: 75, type: .expense),
        Transaction(name: "Grab ride to meeting", emoji: "" , amount: 120, type: .expense),
        Transaction(name: "Netflix Subscription", emoji: "", amount: 349, type: .expense),
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        tableView.delegate = self
        tableView.dataSource = self
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .action, target: self, action: #selector(addTransaction))
    }
    
    @objc func addTransaction() {
        let addTransactionVC = navigationController?.storyboard?.instantiateViewController(identifier: "add_transaction") as! AddTransactionViewController
        addTransactionVC.onSave = { transaction in
            self.transactions.append(transaction)
            print("added transaction")
            print(self.transactions)
            self.tableView.reloadData()
        }
        
        navigationController?.pushViewController(addTransactionVC, animated: true)
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return transactions.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        print("cell working")
        if let cell = tableView.dequeueReusableCell(withIdentifier: "transaction") as? TransactionCell {
            let transaction = transactions[indexPath.row]
            cell.setup(transaction: transaction)
            return cell
        }
        return UITableViewCell()
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 170
    }
    
    
}

