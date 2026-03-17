import SwiftUI

struct ContentView: View {
    @StateObject private var vm = CalculatorViewModel()

    let rows: [[CalcButton]] = [
        [.clear, .percent, .divide, .multiply],
        [.seven, .eight, .nine, .subtract],
        [.four, .five, .six, .add],
        [.one, .two, .three, .equals],
        [.zero, .decimal]
    ]

    var body: some View {
        GeometryReader { geo in
            let isLandscape = geo.size.width > geo.size.height
            let pad: CGFloat = isLandscape ? 8 : 12
            let cols: CGFloat = 4
            let btnW = (geo.size.width - pad * (cols + 1)) / cols
            let btnH: CGFloat = isLandscape
                ? (geo.size.height - pad * 7) / 5.8
                : btnW

            ZStack {
                Color.black.ignoresSafeArea()

                VStack(spacing: 0) {
                    Spacer(minLength: 0)

                    VStack(alignment: .trailing, spacing: 6) {
                        if !vm.expression.isEmpty {
                            Text(vm.expression)
                                .font(.system(size: isLandscape ? 18 : 20,
                                              weight: .light, design: .rounded))
                                .foregroundColor(.gray)
                                .lineLimit(1)
                                .frame(maxWidth: .infinity, alignment: .trailing)
                                .padding(.horizontal, pad)
                        }
                        Text(vm.displayValue)
                            .font(.system(
                                size: isLandscape
                                    ? landscapeFontSize(vm.displayValue)
                                    : portraitFontSize(vm.displayValue),
                                weight: .thin, design: .rounded))
                            .foregroundColor(.white)
                            .minimumScaleFactor(0.3)
                            .lineLimit(1)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .padding(.horizontal, pad)
                    }
                    .frame(minHeight: isLandscape ? geo.size.height * 0.32 : nil,
                           alignment: .bottomTrailing)
                    .padding(.bottom, isLandscape ? 12 : 16)

                    VStack(spacing: pad) {
                        ForEach(0..<rows.count, id: \.self) { r in
                            HStack(spacing: pad) {
                                ForEach(rows[r], id: \.self) { btn in
                                    if btn == .zero {
                                        Button { vm.handleButton(btn) } label: {
                                            Text(btn.rawValue)
                                                .font(.system(size: btnH * 0.4,
                                                              weight: .medium, design: .rounded))
                                                .frame(width: btnW * 2 + pad, height: btnH)
                                                .background(btn.backgroundColor)
                                                .foregroundColor(btn.foregroundColor)
                                                .clipShape(RoundedRectangle(cornerRadius: 14))
                                        }
                                        .buttonStyle(ScaleButtonStyle())
                                    } else {
                                        ButtonView(button: btn, width: btnW, height: btnH) {
                                            vm.handleButton(btn)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    .padding(.horizontal, pad)
                    .padding(.bottom, pad)
                }
            }
        }
        .preferredColorScheme(.dark)
    }

    private func portraitFontSize(_ text: String) -> CGFloat {
        text.count > 9 ? 48 : text.count > 6 ? 64 : 80
    }

    private func landscapeFontSize(_ text: String) -> CGFloat {
        text.count > 9 ? 40 : text.count > 6 ? 56 : 72
    }
}

#Preview {
    ContentView()
}
