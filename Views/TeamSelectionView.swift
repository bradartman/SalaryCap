import SwiftUI

struct TeamSelectionView: View {
    @ObservedObject var vm: CapViewModel

    var body: some View {
        VStack(spacing: 0) {
            header
            pickerRow
            Divider()
        }
        .background(Color(.systemBackground))
    }

    // MARK: - Subviews

    private var header: some View {
        HStack {
            Image(systemName: "football.fill")
                .foregroundColor(.orange)
            Text("NFL Cap Tracker")
                .font(.headline)
            Spacer()
        }
        .padding(.horizontal)
        .padding(.top, 8)
        .padding(.bottom, 4)
    }

    private var pickerRow: some View {
        HStack(spacing: 12) {
            teamPicker
            Divider().frame(height: 44)
            yearPicker
        }
        .padding(.horizontal)
        .padding(.vertical, 4)
    }

    private var teamPicker: some View {
        Menu {
            ForEach(divisions, id: \.self) { division in
                Section(division) {
                    ForEach(teamsIn(division)) { team in
                        Button(team.name) {
                            vm.selectTeam(team)
                        }
                    }
                }
            }
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Team")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                    Text(vm.selectedTeam.abbreviation)
                        .font(.title3.bold())
                }
                Image(systemName: "chevron.up.chevron.down")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var yearPicker: some View {
        Menu {
            ForEach(vm.availableYears, id: \.self) { year in
                Button("\(year)") { vm.selectYear(year) }
            }
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Year")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                    Text(String(vm.selectedYear))
                        .font(.title3.bold())
                }
                Image(systemName: "chevron.up.chevron.down")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Helpers

    private var divisions: [String] {
        Array(Set(NFLTeam.all.map(\.division))).sorted()
    }

    private func teamsIn(_ division: String) -> [NFLTeam] {
        NFLTeam.all.filter { $0.division == division }.sorted { $0.name < $1.name }
    }
}
