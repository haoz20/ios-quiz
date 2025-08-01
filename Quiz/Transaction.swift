//
//  Transaction.swift
//  Quiz
//
//  Created by Swan Htet Aung on 26/7/25.
//

import Foundation

enum TransactionType {
    case income
    case expense
}


class Transaction {
    var name: String
    var emoji: String
    var amount: Int
    var type: TransactionType
    
    init(name: String, emoji: String, amount: Int, type: TransactionType) {
        self.name = name
        self.emoji = emoji
        self.amount = amount
        self.type = type
    }
}
