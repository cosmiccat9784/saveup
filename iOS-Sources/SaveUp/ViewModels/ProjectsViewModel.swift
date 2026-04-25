import Foundation

final class ProjectsViewModel: ObservableObject {
    @Published var projects: [Project] = []
    @Published var contributions: [Contribution] = []

    private let persistence = PersistenceManager.shared

    init() {
        loadData()
    }

    func loadData() {
        projects = persistence.loadProjects()
        contributions = persistence.loadContributions()
    }

    func addProject(name: String, targetAmount: Double) {
        let project = Project(name: name, targetAmount: targetAmount)
        projects.append(project)
        persistence.saveProjects(projects)
    }

    func updateProject(_ project: Project) {
        guard let index = projects.firstIndex(where: { $0.id == project.id }) else { return }
        projects[index] = project
        persistence.saveProjects(projects)
    }

    func deleteProject(_ project: Project) {
        projects.removeAll { $0.id == project.id }
        contributions.removeAll { $0.projectId == project.id }
        persistence.saveProjects(projects)
        persistence.saveContributions(contributions)
    }

    func addMoney(to projectId: UUID, amount: Double) {
        guard let index = projects.firstIndex(where: { $0.id == projectId }) else { return }
        projects[index].currentAmount += amount
        contributions.append(Contribution(projectId: projectId, amount: amount))
        persistence.saveProjects(projects)
        persistence.saveContributions(contributions)
    }

    func project(id: UUID) -> Project? {
        projects.first { $0.id == id }
    }

    func contributions(for projectId: UUID) -> [Contribution] {
        contributions
            .filter { $0.projectId == projectId }
            .sorted { $0.date > $1.date }
    }
}
