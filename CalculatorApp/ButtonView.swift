//
//  ButtonView.swift
//  CalculatorApp
//
//  Created by Done Donev on 13.3.26.
//

import SwiftUI

struct ButtonView: View {
    let button: CalcButton
    let width: CGFloat
    let height: CGFloat
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(button.rawValue)
                .font(.system(size: min(width, height) * 0.4, weight: .medium, design: .rounded))
                .frame(width: width, height: height)
                .background(button.backgroundColor)
                .foregroundColor(button.foregroundColor)
                .clipShape(RoundedRectangle(cornerRadius: 14))
        }
        .buttonStyle(ScaleButtonStyle())
    }
}

struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.91 : 1.0)
            .animation(.easeInOut(duration: 0.08), value: configuration.isPressed)
    }
}
