//
//  ViewModel.swift
//  CalculatorApp
//
//  Created by Done Donev on 13.3.26.
//

import SwiftUI
import Combine

class CalculatorViewModel: ObservableObject {
    @Published var displayValue: String = "0"
    @Published var expression: String = ""

    private var currentInput: String = "0"
    private var previousInput: Double = 0
    private var currentOperation: Operation = .none
    private var justEvaluated = false
    private var waitingForOperand = false

    func handleButton(_ button: CalcButton) {
        switch button {
        case .clear: clear()
        case .percent: applyPercent()
        case .equals: evaluate()
        case .add: setOperation(.add, symbol: "+")
        case .subtract: setOperation(.subtract, symbol: "−")
        case .multiply: setOperation(.multiply, symbol: "×")
        case .divide: setOperation(.divide, symbol: "÷")
        case .decimal: appendDecimal()
        default: appendDigit(button.rawValue)
        }
    }

    private func clear() {
        currentInput = "0"; previousInput = 0; currentOperation = .none
        displayValue = "0"; expression = ""; justEvaluated = false; waitingForOperand = false
    }

    private func applyPercent() {
        guard let val = Double(currentInput) else { return }
        currentInput = format(val / 100)
        displayValue = currentInput
    }

    private func appendDigit(_ digit: String) {
        if (justEvaluated || waitingForOperand) {
            currentInput = digit; justEvaluated = false; waitingForOperand = false
        } else {
            currentInput = currentInput == "0"
                ? digit
                : (currentInput.count < 12 ? currentInput + digit : currentInput)
        }
        displayValue = currentInput
    }

    private func appendDecimal() {
        if waitingForOperand { currentInput = "0."; waitingForOperand = false }
        else if !currentInput.contains(".") { currentInput += "." }
        displayValue = currentInput
    }

    private func setOperation(_ op: Operation, symbol: String) {
        if !waitingForOperand {
            if currentOperation != .none && !justEvaluated { performCalculation() }
            else { previousInput = Double(currentInput) ?? 0 }
        }
        currentOperation = op
        expression = "\(format(previousInput)) \(symbol)"
        waitingForOperand = true; justEvaluated = false
    }

    private func evaluate() {
        guard currentOperation != .none else { return }
        performCalculation()
        currentOperation = .none; expression = ""; justEvaluated = true; waitingForOperand = false
    }

    private func performCalculation() {
        let rhs = Double(currentInput) ?? 0
        var result: Double
        switch currentOperation {
        case .add: result = previousInput + rhs
        case .subtract: result = previousInput - rhs
        case .multiply: result = previousInput * rhs
        case .divide:
            guard rhs != 0 else { displayValue = "Error"; return }
            result = previousInput / rhs
        case .none:     result = rhs
        }
        currentInput = format(result); previousInput = result; displayValue = currentInput
    }

    private func format(_ v: Double) -> String {
        if v.isNaN || v.isInfinite { return "Error" }
        if v == v.rounded() && abs(v) < 1e12 { return String(Int(v)) }
        return String(format: "%.8g", v)
    }
}
