import Foundation

struct Player: Identifiable, Hashable {
    let id: String          // overthecap player slug
    let name: String
    let position: String
    let number: Int
    let contractYears: [ContractYear]

    var currentCapHit: Int { contractYears.first?.capHit ?? 0 }
}

struct ContractYear: Identifiable, Hashable {
    let id = UUID()
    let year: Int
    let totalValue: Int     // cumulative contract value through this year
    let capHit: Int
    let totalCap: Int       // league salary cap for that year (for % calc)

    var capHitPercent: Double {
        guard totalCap > 0 else { return 0 }
        return Double(capHit) / Double(totalCap) * 100
    }
}

struct TeamCapYear: Identifiable, Hashable {
    let id = UUID()
    let year: Int
    let totalSalary: Int
    let salaryCap: Int

    var delta: Int { totalSalary - salaryCap }
    var isOverCap: Bool { delta > 0 }
}

// MARK: - Formatting helpers

extension Int {
    var asDollars: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: self)) ?? "$\(self)"
    }

    var asMillions: String {
        let m = Double(self) / 1_000_000
        return String(format: "$%.2fM", m)
    }
}
