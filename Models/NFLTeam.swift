import Foundation

struct NFLTeam: Identifiable, Hashable {
    let id: String           // overthecap slug, e.g. "chicago-bears"
    let name: String
    let abbreviation: String
    let division: String

    static let all: [NFLTeam] = [
        NFLTeam(id: "arizona-cardinals",      name: "Arizona Cardinals",      abbreviation: "ARI", division: "NFC West"),
        NFLTeam(id: "atlanta-falcons",         name: "Atlanta Falcons",         abbreviation: "ATL", division: "NFC South"),
        NFLTeam(id: "baltimore-ravens",        name: "Baltimore Ravens",        abbreviation: "BAL", division: "AFC North"),
        NFLTeam(id: "buffalo-bills",           name: "Buffalo Bills",           abbreviation: "BUF", division: "AFC East"),
        NFLTeam(id: "carolina-panthers",       name: "Carolina Panthers",       abbreviation: "CAR", division: "NFC South"),
        NFLTeam(id: "chicago-bears",           name: "Chicago Bears",           abbreviation: "CHI", division: "NFC North"),
        NFLTeam(id: "cincinnati-bengals",      name: "Cincinnati Bengals",      abbreviation: "CIN", division: "AFC North"),
        NFLTeam(id: "cleveland-browns",        name: "Cleveland Browns",        abbreviation: "CLE", division: "AFC North"),
        NFLTeam(id: "dallas-cowboys",          name: "Dallas Cowboys",          abbreviation: "DAL", division: "NFC East"),
        NFLTeam(id: "denver-broncos",          name: "Denver Broncos",          abbreviation: "DEN", division: "AFC West"),
        NFLTeam(id: "detroit-lions",           name: "Detroit Lions",           abbreviation: "DET", division: "NFC North"),
        NFLTeam(id: "green-bay-packers",       name: "Green Bay Packers",       abbreviation: "GB",  division: "NFC North"),
        NFLTeam(id: "houston-texans",          name: "Houston Texans",          abbreviation: "HOU", division: "AFC South"),
        NFLTeam(id: "indianapolis-colts",      name: "Indianapolis Colts",      abbreviation: "IND", division: "AFC South"),
        NFLTeam(id: "jacksonville-jaguars",    name: "Jacksonville Jaguars",    abbreviation: "JAX", division: "AFC South"),
        NFLTeam(id: "kansas-city-chiefs",      name: "Kansas City Chiefs",      abbreviation: "KC",  division: "AFC West"),
        NFLTeam(id: "las-vegas-raiders",       name: "Las Vegas Raiders",       abbreviation: "LV",  division: "AFC West"),
        NFLTeam(id: "los-angeles-chargers",    name: "Los Angeles Chargers",    abbreviation: "LAC", division: "AFC West"),
        NFLTeam(id: "los-angeles-rams",        name: "Los Angeles Rams",        abbreviation: "LAR", division: "NFC West"),
        NFLTeam(id: "miami-dolphins",          name: "Miami Dolphins",          abbreviation: "MIA", division: "AFC East"),
        NFLTeam(id: "minnesota-vikings",       name: "Minnesota Vikings",       abbreviation: "MIN", division: "NFC North"),
        NFLTeam(id: "new-england-patriots",    name: "New England Patriots",    abbreviation: "NE",  division: "AFC East"),
        NFLTeam(id: "new-orleans-saints",      name: "New Orleans Saints",      abbreviation: "NO",  division: "NFC South"),
        NFLTeam(id: "new-york-giants",         name: "New York Giants",         abbreviation: "NYG", division: "NFC East"),
        NFLTeam(id: "new-york-jets",           name: "New York Jets",           abbreviation: "NYJ", division: "AFC East"),
        NFLTeam(id: "philadelphia-eagles",     name: "Philadelphia Eagles",     abbreviation: "PHI", division: "NFC East"),
        NFLTeam(id: "pittsburgh-steelers",     name: "Pittsburgh Steelers",     abbreviation: "PIT", division: "AFC North"),
        NFLTeam(id: "san-francisco-49ers",     name: "San Francisco 49ers",     abbreviation: "SF",  division: "NFC West"),
        NFLTeam(id: "seattle-seahawks",        name: "Seattle Seahawks",        abbreviation: "SEA", division: "NFC West"),
        NFLTeam(id: "tampa-bay-buccaneers",    name: "Tampa Bay Buccaneers",    abbreviation: "TB",  division: "NFC South"),
        NFLTeam(id: "tennessee-titans",        name: "Tennessee Titans",        abbreviation: "TEN", division: "AFC South"),
        NFLTeam(id: "washington-commanders",   name: "Washington Commanders",   abbreviation: "WAS", division: "NFC East"),
    ]
}
