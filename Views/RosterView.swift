import SwiftUI

struct RosterView: View {
    @ObservedObject var vm: CapViewModel

    var body: some View {
        List {
            allRow
            Section("Roster — sorted by cap hit") {
                ForEach(vm.roster) { player in
                    playerRow(player)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle(vm.selectedTeam.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Rows

    private var allRow: some View {
        Button {
            vm.selectPlayer(nil)
        } label: {
            HStack {
                Image(systemName: "person.3.fill")
                    .foregroundColor(.blue)
                    .frame(width: 32)
                Text("All Players — Team Cap View")
                    .fontWeight(.semibold)
                Spacer()
                if vm.selectedPlayer == nil {
                    Image(systemName: "checkmark")
                        .foregroundColor(.blue)
                }
            }
        }
        .buttonStyle(.plain)
    }

    private func playerRow(_ player: Player) -> some View {
        Button {
            vm.selectPlayer(player)
        } label: {
            HStack(spacing: 12) {
                Text(player.position)
                    .font(.caption.bold())
                    .foregroundColor(.white)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 3)
                    .background(positionColor(player.position))
                    .cornerRadius(4)
                    .frame(width: 42)

                VStack(alignment: .leading, spacing: 2) {
                    Text(player.name)
                        .font(.body)
                    Text(player.currentCapHit.asMillions + " cap hit")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Spacer()
                if vm.selectedPlayer?.id == player.id {
                    Image(systemName: "checkmark")
                        .foregroundColor(.blue)
                }
            }
        }
        .buttonStyle(.plain)
    }

    // MARK: - Helpers

    private func positionColor(_ pos: String) -> Color {
        switch pos {
        case "QB": return .purple
        case "RB": return .green
        case "WR": return .blue
        case "TE": return .teal
        case "OT", "OG", "C": return .orange
        case "DE", "DT", "OLB", "MLB", "ILB": return .red
        case "CB", "S", "FS", "SS": return .indigo
        case "K", "P", "LS": return .gray
        default: return .gray
        }
    }
}
