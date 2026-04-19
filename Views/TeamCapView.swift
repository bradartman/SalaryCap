import SwiftUI

struct TeamCapView: View {
    @ObservedObject var vm: CapViewModel

    var rows: [TeamCapYear] { vm.filteredTeamCapRows }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                teamHeader
                if rows.isEmpty {
                    emptyState
                } else {
                    capTable
                    legend
                }
            }
            .padding()
        }
        .navigationTitle("Team Cap Summary")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGroupedBackground))
    }

    // MARK: - Subviews

    private var teamHeader: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(vm.selectedTeam.name)
                    .font(.title2.bold())
                Text("Showing \(vm.selectedYear) through \(rows.last?.year ?? vm.selectedYear)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            Spacer()
            summaryBadge
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
    }

    private var summaryBadge: some View {
        let currentRow = rows.first
        let delta = currentRow?.delta ?? 0
        let isOver = delta > 0
        return VStack(spacing: 2) {
            Text(isOver ? "OVER CAP" : "UNDER CAP")
                .font(.caption2.bold())
                .foregroundColor(isOver ? .red : .green)
            Text(abs(delta).asMillions)
                .font(.title3.bold())
                .foregroundColor(isOver ? .red : .green)
            Text(String(vm.selectedYear))
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .padding(10)
        .background((isOver ? Color.red : Color.green).opacity(0.12))
        .cornerRadius(8)
    }

    private var capTable: some View {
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
            Text("Total Salary")
                .frame(width: 100, alignment: .trailing)
            Text("Cap")
                .frame(width: 80, alignment: .trailing)
            Text("Over/Under")
                .frame(width: 90, alignment: .trailing)
        }
        .font(.caption.bold())
        .foregroundColor(.secondary)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(Color(.tertiarySystemBackground))
        .cornerRadius(12, corners: [.topLeft, .topRight])
    }

    private func tableRow(_ row: TeamCapYear, isEven: Bool) -> some View {
        HStack {
            Text(String(row.year))
                .font(.body.monospacedDigit())
                .frame(width: 48, alignment: .leading)
            Spacer()
            Text(row.totalSalary == 0 ? "—" : row.totalSalary.asMillions)
                .font(.body.monospacedDigit())
                .frame(width: 100, alignment: .trailing)
            Text(row.salaryCap.asMillions)
                .font(.body.monospacedDigit())
                .foregroundColor(.secondary)
                .frame(width: 80, alignment: .trailing)
            deltaLabel(row)
                .frame(width: 90, alignment: .trailing)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(isEven ? Color.clear : Color(.systemBackground).opacity(0.3))
    }

    private func deltaLabel(_ row: TeamCapYear) -> some View {
        let d = row.delta
        if row.totalSalary == 0 {
            return AnyView(Text("—").font(.body).foregroundColor(.secondary))
        }
        let prefix = d > 0 ? "+" : ""
        return AnyView(
            Text(prefix + d.asMillions)
                .font(.body.monospacedDigit().bold())
                .foregroundColor(d > 0 ? .red : .green)
        )
    }

    private var legend: some View {
        HStack(spacing: 16) {
            legendItem(color: .green, label: "Under cap")
            legendItem(color: .red, label: "Over cap")
            Text("·  Projected caps used for future years")
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .padding(.horizontal, 4)
    }

    private func legendItem(color: Color, label: String) -> some View {
        HStack(spacing: 4) {
            Circle().fill(color).frame(width: 8, height: 8)
            Text(label).font(.caption2).foregroundColor(.secondary)
        }
    }

    private var emptyState: some View {
        VStack(spacing: 8) {
            Image(systemName: "chart.bar.xaxis")
                .font(.largeTitle)
                .foregroundColor(.secondary)
            Text("No cap data for \(vm.selectedYear)+")
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(40)
    }
}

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
