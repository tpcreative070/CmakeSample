//
//  ContentViewModel.swift
//  SwiftUISample
//
//  Created by Tran Thanh Phong on 10/11/25.
//

import Foundation
import CalculationPackage

class CalculationViewModel: ObservableObject {
    @Published var balance: Int32
    private var atm: CalculationWrapper

    init(atm: CalculationWrapper = CalculationWrapper(initialBalance: 1000)) {
        self.atm = atm
        self.balance = atm.getBalance()
    }

    func withdraw(amount: String) {
        guard let value = Int32(amount), atm.withdraw(amount: value) else { return }
        balance = atm.getBalance()
    }
}
