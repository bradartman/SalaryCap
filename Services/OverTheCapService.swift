import Foundation

// Production scraper — fetches and parses overthecap.com pages.
// Swap MockCapDataService for this in CapViewModel once validated.
final class OverTheCapService: CapDataService {

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchRoster(teamID: String) async throws -> [Player] {
        let url = URL(string: "https://overthecap.com/teams/\(teamID)")!
        let (data, _) = try await session.data(from: url)
        let html = String(data: data, encoding: .utf8) ?? ""
        return try parseRoster(html: html, teamID: teamID)
    }

    func fetchTeamCap(teamID: String) async throws -> [TeamCapYear] {
        let url = URL(string: "https://overthecap.com/teams/\(teamID)")!
        let (data, _) = try await session.data(from: url)
        let html = String(data: data, encoding: .utf8) ?? ""
        return try parseTeamCap(html: html)
    }

    // MARK: - Parsing (implement when integrating real data)

    private func parseRoster(html: String, teamID: String) throws -> [Player] {
        // TODO: Parse the "Current Roster Contracts" table on the team page.
        // Table columns: Player | Pos | Age | Years | Total Value | Cap Hit | ...
        // overthecap uses id="cap-table" or class="salary-table"
        throw CapServiceError.notImplemented
    }

    private func parseTeamCap(html: String) throws -> [TeamCapYear] {
        // TODO: Parse the year-by-year cap summary table.
        throw CapServiceError.notImplemented
    }
}

enum CapServiceError: LocalizedError {
    case notImplemented
    case parseFailure(String)
    case networkFailure(Error)

    var errorDescription: String? {
        switch self {
        case .notImplemented:    return "Live data not yet implemented — using mock data."
        case .parseFailure(let m): return "Parse error: \(m)"
        case .networkFailure(let e): return "Network error: \(e.localizedDescription)"
        }
    }
}
