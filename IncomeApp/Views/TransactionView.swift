//
//  TransactionView.swift
//  IncomeApp
//
//  Created by Lin Htet Ko Macbook Pro on 10/9/2568 BE.
//

import SwiftUI

struct TransactionView: View {
    let transaction: TransactionModel
    var body: some View {
        VStack {
            HStack {
                Spacer()
                Text("13/11/24")
                Spacer()
            }.padding(.vertical, 5).font(.system(size: 14))
                .background(Color.lightGrayShade)
                .clipShape(RoundedRectangle(cornerRadius: 5))
            HStack {
                Image(systemName: transaction.type == TransactionTypeModel.expense ? "arrow.down.forward" : "arrow.up.forward")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(transaction.type == TransactionTypeModel.expense ? Color.red : Color.green)
                VStack(alignment: .leading, spacing: 5) {
                    HStack {
                        Text(transaction.title)
                            .font(.system(size: 15, weight: .bold))
                        Spacer()
                        Text(String(transaction.amount))
                            .font(.system(size: 15, weight: .bold))
                    }
                    Text("Completed")
                        .font(.system(size: 15))
                }
            }
        }.listRowSeparator(.hidden)
    }
}


#Preview {
    TransactionView(transaction: TransactionModel(title: "Apple", amount: 5.0, type: .expense, date: Date()))
}
