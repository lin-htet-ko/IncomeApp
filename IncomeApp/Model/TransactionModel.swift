//
//  TransactionModel.swift
//  IncomeApp
//
//  Created by Lin Htet Ko Macbook Pro on 10/9/2568 BE.
//

import Foundation


struct TransactionModel: Identifiable {
    
    let id = UUID()
    let title: String
    let amount: Double
    let type: TransactionTypeModel
    let date: Date
    
    var displayDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter.string(from: date)
    }
    
    var displayAmt: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = 2
        return formatter.string(from: amount as NSNumber)!
    }
}
