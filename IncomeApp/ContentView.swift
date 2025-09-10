//
//  ContentView.swift
//  IncomeApp
//
//  Created by Lin Htet Ko Macbook Pro on 10/9/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State private var transactions: [TransactionModel] = [
        TransactionModel(title: "Apple", amount: 5.0, type: .expense, date: Date()),
        TransactionModel(title: "Apple", amount: 5.0, type: .expense, date: Date())
    ]
    
    var body: some View {
        VStack{
            List {
                ForEach(transactions) { transaction in
                    TransactionView(transaction: transaction)
                }
            }.scrollContentBackground(.hidden)
        }
    }
}

#Preview {
    ContentView()
}
