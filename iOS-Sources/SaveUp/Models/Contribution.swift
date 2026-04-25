import Foundation

struct Contribution: Identifiable, Codable, Equatable {
    var id: UUID
    var projectId: UUID
    var amount: Double
    var date: Date

    init(id: UUID = UUID(), projectId: UUID, amount: Double, date: Date = Date()) {
        self.id = id
        self.projectId = projectId
        self.amount = amount
        self.date = date
    }
}
