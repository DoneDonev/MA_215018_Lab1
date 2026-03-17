//
//  Model.swift
//  CalculatorApp
//
//  Created by Done Donev on 13.3.26.
//

import SwiftUI

enum CalcButton: String, Hashable {
    case zero = "0", one = "1", two = "2", three = "3", four = "4"
    case five = "5", six = "6", seven = "7", eight = "8", nine = "9"
    case decimal = ".", equals = "="
    case add = "+", subtract = "−", multiply = "×", divide = "÷"
    case clear = "AC", percent = "%"

    var backgroundColor: Color {
        switch self {
        case .clear, .percent:
            return Color(.systemGray3)
        case .add, .subtract, .multiply, .divide, .equals:
            return .orange
        default:
            return Color(.systemGray6)
        }
    }

    var foregroundColor: Color {
        switch self {
        case .clear, .percent: return .black
        default:               return .white
        }
    }
}

enum Operation {
    case add, subtract, multiply, divide, none
}
