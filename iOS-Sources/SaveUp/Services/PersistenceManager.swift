import Foundation

final class PersistenceManager {
    static let shared = PersistenceManager()

    private let projectsKey = "saveup_projects"
    private let contributionsKey = "saveup_contributions"

    private init() {}

    func loadProjects() -> [Project] {
        guard
            let data = UserDefaults.standard.data(forKey: projectsKey),
            let projects = try? JSONDecoder().decode([Project].self, from: data)
        else {
            return []
        }
        return projects
    }

    func saveProjects(_ projects: [Project]) {
        guard let data = try? JSONEncoder().encode(projects) else { return }
        UserDefaults.standard.set(data, forKey: projectsKey)
    }

    func loadContributions() -> [Contribution] {
        guard
            let data = UserDefaults.standard.data(forKey: contributionsKey),
            let contributions = try? JSONDecoder().decode([Contribution].self, from: data)
        else {
            return []
        }
        return contributions
    }

    func saveContributions(_ contributions: [Contribution]) {
        guard let data = try? JSONEncoder().encode(contributions) else { return }
        UserDefaults.standard.set(data, forKey: contributionsKey)
    }
}
