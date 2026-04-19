import Foundation

// Projected league caps — update yearly or fetch from overthecap
private let projectedCaps: [Int: Int] = [
    2026: 279_000_000,
    2027: 295_000_000,
    2028: 312_000_000,
    2029: 330_000_000,
    2030: 349_000_000,
    2031: 369_000_000,
]

final class MockCapDataService: CapDataService {

    func fetchRoster(teamID: String) async throws -> [Player] {
        try await Task.sleep(nanoseconds: 400_000_000) // simulate network
        return mockRosters[teamID] ?? []
    }

    func fetchTeamCap(teamID: String) async throws -> [TeamCapYear] {
        try await Task.sleep(nanoseconds: 300_000_000)
        return mockTeamCap[teamID] ?? []
    }
}

// MARK: - Mock data

private let mockRosters: [String: [Player]] = [
    "chicago-bears": [
        Player(id: "caleb-williams", name: "Caleb Williams", position: "QB", number: 18, contractYears: [
            ContractYear(year: 2026, totalValue: 39_000_000, capHit: 9_817_528, totalCap: 279_000_000),
            ContractYear(year: 2027, totalValue: 39_000_000, capHit: 9_817_528, totalCap: 295_000_000),
            ContractYear(year: 2028, totalValue: 39_000_000, capHit: 9_817_528, totalCap: 312_000_000),
            ContractYear(year: 2029, totalValue: 39_000_000, capHit: 9_817_528, totalCap: 330_000_000),
        ]),
        Player(id: "darnell-wright", name: "Darnell Wright", position: "OT", number: 58, contractYears: [
            ContractYear(year: 2026, totalValue: 18_000_000, capHit: 4_500_000, totalCap: 279_000_000),
            ContractYear(year: 2027, totalValue: 18_000_000, capHit: 4_500_000, totalCap: 295_000_000),
        ]),
        Player(id: "keenan-allen", name: "Keenan Allen", position: "WR", number: 13, contractYears: [
            ContractYear(year: 2026, totalValue: 23_000_000, capHit: 23_000_000, totalCap: 279_000_000),
        ]),
        Player(id: "cole-kmet", name: "Cole Kmet", position: "TE", number: 85, contractYears: [
            ContractYear(year: 2026, totalValue: 14_200_000, capHit: 9_200_000, totalCap: 279_000_000),
            ContractYear(year: 2027, totalValue: 14_200_000, capHit: 7_000_000, totalCap: 295_000_000),
        ]),
        Player(id: "montez-sweat", name: "Montez Sweat", position: "DE", number: 90, contractYears: [
            ContractYear(year: 2026, totalValue: 98_000_000, capHit: 26_000_000, totalCap: 279_000_000),
            ContractYear(year: 2027, totalValue: 98_000_000, capHit: 26_000_000, totalCap: 295_000_000),
            ContractYear(year: 2028, totalValue: 98_000_000, capHit: 26_000_000, totalCap: 312_000_000),
            ContractYear(year: 2029, totalValue: 98_000_000, capHit: 23_000_000, totalCap: 330_000_000),
        ]),
    ],
    "green-bay-packers": [
        Player(id: "jordan-love", name: "Jordan Love", position: "QB", number: 10, contractYears: [
            ContractYear(year: 2026, totalValue: 220_000_000, capHit: 63_000_000, totalCap: 279_000_000),
            ContractYear(year: 2027, totalValue: 220_000_000, capHit: 53_000_000, totalCap: 295_000_000),
            ContractYear(year: 2028, totalValue: 220_000_000, capHit: 53_000_000, totalCap: 312_000_000),
            ContractYear(year: 2029, totalValue: 220_000_000, capHit: 51_000_000, totalCap: 330_000_000),
        ]),
        Player(id: "jayden-reed", name: "Jayden Reed", position: "WR", number: 11, contractYears: [
            ContractYear(year: 2026, totalValue: 16_000_000, capHit: 4_033_374, totalCap: 279_000_000),
            ContractYear(year: 2027, totalValue: 16_000_000, capHit: 4_033_374, totalCap: 295_000_000),
        ]),
        Player(id: "jaire-alexander", name: "Jaire Alexander", position: "CB", number: 23, contractYears: [
            ContractYear(year: 2026, totalValue: 84_000_000, capHit: 19_250_000, totalCap: 279_000_000),
            ContractYear(year: 2027, totalValue: 84_000_000, capHit: 21_750_000, totalCap: 295_000_000),
            ContractYear(year: 2028, totalValue: 84_000_000, capHit: 21_750_000, totalCap: 312_000_000),
        ]),
        Player(id: "rashan-gary", name: "Rashan Gary", position: "OLB", number: 52, contractYears: [
            ContractYear(year: 2026, totalValue: 51_750_000, capHit: 17_250_000, totalCap: 279_000_000),
            ContractYear(year: 2027, totalValue: 51_750_000, capHit: 17_250_000, totalCap: 295_000_000),
        ]),
    ],
    "kansas-city-chiefs": [
        Player(id: "patrick-mahomes", name: "Patrick Mahomes", position: "QB", number: 15, contractYears: [
            ContractYear(year: 2026, totalValue: 450_000_000, capHit: 63_397_500, totalCap: 279_000_000),
            ContractYear(year: 2027, totalValue: 450_000_000, capHit: 63_397_500, totalCap: 295_000_000),
            ContractYear(year: 2028, totalValue: 450_000_000, capHit: 63_397_500, totalCap: 312_000_000),
            ContractYear(year: 2029, totalValue: 450_000_000, capHit: 63_397_500, totalCap: 330_000_000),
            ContractYear(year: 2030, totalValue: 450_000_000, capHit: 63_397_500, totalCap: 349_000_000),
        ]),
        Player(id: "travis-kelce", name: "Travis Kelce", position: "TE", number: 87, contractYears: [
            ContractYear(year: 2026, totalValue: 34_250_000, capHit: 17_125_000, totalCap: 279_000_000),
        ]),
        Player(id: "chris-jones", name: "Chris Jones", position: "DT", number: 95, contractYears: [
            ContractYear(year: 2026, totalValue: 160_000_000, capHit: 31_500_000, totalCap: 279_000_000),
            ContractYear(year: 2027, totalValue: 160_000_000, capHit: 31_500_000, totalCap: 295_000_000),
            ContractYear(year: 2028, totalValue: 160_000_000, capHit: 38_000_000, totalCap: 312_000_000),
            ContractYear(year: 2029, totalValue: 160_000_000, capHit: 33_500_000, totalCap: 330_000_000),
        ]),
    ],
]

private let mockTeamCap: [String: [TeamCapYear]] = [
    "chicago-bears": [
        TeamCapYear(year: 2026, totalSalary: 241_500_000, salaryCap: 279_000_000),
        TeamCapYear(year: 2027, totalSalary: 255_000_000, salaryCap: 295_000_000),
        TeamCapYear(year: 2028, totalSalary: 198_000_000, salaryCap: 312_000_000),
        TeamCapYear(year: 2029, totalSalary: 112_000_000, salaryCap: 330_000_000),
        TeamCapYear(year: 2030, totalSalary:  42_000_000, salaryCap: 349_000_000),
        TeamCapYear(year: 2031, totalSalary:       0,     salaryCap: 369_000_000),
    ],
    "green-bay-packers": [
        TeamCapYear(year: 2026, totalSalary: 287_000_000, salaryCap: 279_000_000),
        TeamCapYear(year: 2027, totalSalary: 274_000_000, salaryCap: 295_000_000),
        TeamCapYear(year: 2028, totalSalary: 198_000_000, salaryCap: 312_000_000),
        TeamCapYear(year: 2029, totalSalary:  88_000_000, salaryCap: 330_000_000),
        TeamCapYear(year: 2030, totalSalary:  22_000_000, salaryCap: 349_000_000),
        TeamCapYear(year: 2031, totalSalary:       0,     salaryCap: 369_000_000),
    ],
    "kansas-city-chiefs": [
        TeamCapYear(year: 2026, totalSalary: 295_000_000, salaryCap: 279_000_000),
        TeamCapYear(year: 2027, totalSalary: 281_000_000, salaryCap: 295_000_000),
        TeamCapYear(year: 2028, totalSalary: 265_000_000, salaryCap: 312_000_000),
        TeamCapYear(year: 2029, totalSalary: 220_000_000, salaryCap: 330_000_000),
        TeamCapYear(year: 2030, totalSalary: 110_000_000, salaryCap: 349_000_000),
        TeamCapYear(year: 2031, totalSalary:       0,     salaryCap: 369_000_000),
    ],
]
