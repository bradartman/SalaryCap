import Foundation
import Combine

@MainActor
final class CapViewModel: ObservableObject {

    // MARK: - Selection state
    @Published var selectedTeam: NFLTeam = NFLTeam.all[5]   // Chicago Bears default
    @Published var selectedYear: Int = Calendar.current.component(.year, from: Date())
    @Published var selectedPlayer: Player? = nil   // nil = "All"

    // MARK: - Loaded data
    @Published var roster: [Player] = []
    @Published var teamCapYears: [TeamCapYear] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil

    let service: CapDataService
    let availableYears: [Int]

    init(service: CapDataService = MockCapDataService()) {
        self.service = service
        let current = Calendar.current.component(.year, from: Date())
        self.availableYears = Array(current...(current + 6))
    }

    // MARK: - Data loading

    func loadData() {
        Task {
            isLoading = true
            errorMessage = nil
            do {
                async let rosterTask    = service.fetchRoster(teamID: selectedTeam.id)
                async let teamCapTask   = service.fetchTeamCap(teamID: selectedTeam.id)
                let (r, c) = try await (rosterTask, teamCapTask)
                roster = r.sorted { $0.currentCapHit > $1.currentCapHit }
                teamCapYears = c.sorted { $0.year < $1.year }
            } catch {
                errorMessage = error.localizedDescription
                roster = []
                teamCapYears = []
            }
            isLoading = false
        }
    }

    // MARK: - Derived data

    /// Contract rows filtered to selectedYear and beyond for the selected player
    var playerContractRows: [ContractYear] {
        guard let player = selectedPlayer else { return [] }
        return player.contractYears
            .filter { $0.year >= selectedYear }
            .sorted { $0.year < $1.year }
    }

    /// Team cap rows filtered to selectedYear and beyond
    var filteredTeamCapRows: [TeamCapYear] {
        teamCapYears.filter { $0.year >= selectedYear }
    }

    // MARK: - Actions

    func selectTeam(_ team: NFLTeam) {
        guard team != selectedTeam else { return }
        selectedTeam = team
        selectedPlayer = nil
        loadData()
    }

    func selectYear(_ year: Int) {
        selectedYear = year
    }

    func selectPlayer(_ player: Player?) {
        selectedPlayer = player
    }
}
