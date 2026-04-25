import SwiftUI

struct CircularProgressView: View {
    let progress: Double
    var lineWidth: CGFloat = 14

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.secondary.opacity(0.2), lineWidth: lineWidth)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    Color.accentColor,
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 0.25), value: progress)
        }
    }
}

struct ProgressAmountView: View {
    let currentAmount: Double
    let targetAmount: Double
    let progress: Double

    private static let currencyFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = 0
        return formatter
    }()

    var body: some View {
        ZStack {
            CircularProgressView(progress: progress)

            VStack(spacing: 4) {
                Text(Self.currencyFormatter.string(from: NSNumber(value: currentAmount)) ?? "$0")
                    .font(.system(size: 30, weight: .bold))
                Text("of \(Self.currencyFormatter.string(from: NSNumber(value: targetAmount)) ?? "$0")")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
