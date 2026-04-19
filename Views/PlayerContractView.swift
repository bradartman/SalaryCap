import SwiftUI

struct PlayerContractView: View {
    @ObservedObject var vm: CapViewModel
    let player: Player

    var rows: [ContractYear] { vm.playerContractRows }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                playerHeader
                if rows.isEmpty {
                    emptyState
                } else {
                    contractTable
                }
            }
            .padding()
        }
        .navigationTitle(player.name)
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGroupedBackground))
    }

    // MARK: - Subviews

    private var playerHeader: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color(.secondarySystemBackground))
                    .frame(width: 60, height: 60)
                VStack(spacing: 2) {
                    Text("#\(player.number)")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                    Text(player.position)
                        .font(.title3.bold())
                }
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(player.name)
                    .font(.title2.bold())
                Text(vm.selectedTeam.name)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                HStack(spacing: 4) {
                    Image(systemName: "dollarsign.circle.fill")
                        .foregroundColor(.green)
                        .font(.caption)
                    Text("\(rows.count) contract year\(rows.count == 1 ? "" : "s") shown")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            Spacer()
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
    }

    private var contractTable: some View {
        VStack(spacing: 0) {
            tableHeader
            ForEach(Array(rows.enumerated()), id: \.element.id) { idx, row in
                tableRow(row, isEven: idx % 2 == 0)
                if idx < rows.count - 1 {
                    Divider().padding(.leading, 16)
                }
            }
        }
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
    }

    private var tableHeader: some View {
        HStack {
            Text("Year")
                .frame(width: 48, alignment: .leading)
            Spacer()
            Text("Total Value")
                .frame(width: 90, alignment: .trailing)
            Text("Cap Hit")
                .frame(width: 80, alignment: .trailing)
            Text("% of Cap")
                .frame(width: 70, alignment: .trailing)
        }
        .font(.caption.bold())
        .foregroundColor(.secondary)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(Color(.tertiarySystemBackground))
        .cornerRadius(12, corners: [.topLeft, .topRight])
    }

    private func tableRow(_ row: ContractYear, isEven: Bool) -> some View {
        HStack {
            Text(String(row.year))
                .font(.body.monospacedDigit())
                .frame(width: 48, alignment: .leading)
            Spacer()
            Text(row.totalValue.asMillions)
                .font(.body.monospacedDigit())
                .frame(width: 90, alignment: .trailing)
            Text(row.capHit.asMillions)
                .font(.body.monospacedDigit())
                .foregroundColor(capHitColor(row.capHit, of: row.totalCap))
                .frame(width: 80, alignment: .trailing)
            Text(String(format: "%.1f%%", row.capHitPercent))
                .font(.body.monospacedDigit())
                .foregroundColor(percentColor(row.capHitPercent))
                .frame(width: 70, alignment: .trailing)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(isEven ? Color.clear : Color(.systemBackground).opacity(0.3))
    }

    private var emptyState: some View {
        VStack(spacing: 8) {
            Image(systemName: "doc.text.magnifyingglass")
                .font(.largeTitle)
                .foregroundColor(.secondary)
            Text("No contract data for \(vm.selectedYear)+")
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(40)
    }

    // MARK: - Color helpers

    private func capHitColor(_ hit: Int, of cap: Int) -> Color {
        let pct = Double(hit) / Double(cap)
        if pct > 0.15 { return .red }
        if pct > 0.08 { return .orange }
        return .primary
    }

    private func percentColor(_ pct: Double) -> Color {
        if pct > 15 { return .red }
        if pct > 8  { return .orange }
        return .primary
    }
}

// MARK: - Corner radius helper

private extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

private struct RoundedCorner: Shape {
    var radius: CGFloat
    var corners: UIRectCorner
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
