import Foundation

protocol CapDataService {
    /// Returns the roster for a team. Players include full contract data.
    func fetchRoster(teamID: String) async throws -> [Player]

    /// Returns year-by-year cap totals for the team.
    func fetchTeamCap(teamID: String) async throws -> [TeamCapYear]
}
