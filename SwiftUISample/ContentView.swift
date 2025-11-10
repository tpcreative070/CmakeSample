//
//  ContentView.swift
//  SwiftUISample
//
//  Created by Tran Thanh Phong on 10/11/25.
//

import SwiftUI


struct ContentView: View {
    @State private var input = ""
    @ObservedObject var viewModel: CalculationViewModel

    var body: some View {
        VStack(spacing: 20) {
            Text("🏧 ATM Machine 🏧").font(.largeTitle)
            Text("Balance: \(viewModel.balance)").font(.title2)
            TextField("Amount", text: $input)
                .keyboardType(.numberPad)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            Button("Withdraw") {
                viewModel.withdraw(amount: input)
                input = ""
            }
            .buttonStyle(.borderedProminent)
            Spacer()
        }
        .padding()
    }
}
