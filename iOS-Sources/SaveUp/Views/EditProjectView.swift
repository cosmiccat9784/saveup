import SwiftUI

struct EditProjectView: View {
    let project: Project
    @ObservedObject var viewModel: ProjectsViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var name: String
    @State private var targetAmountText: String

    init(project: Project, viewModel: ProjectsViewModel) {
        self.project = project
        self.viewModel = viewModel
        _name = State(initialValue: project.name)
        _targetAmountText = State(initialValue: String(format: "%.0f", project.targetAmount))
    }

    private var targetAmount: Double { Double(targetAmountText) ?? 0 }

    private var isValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && targetAmount > 0
    }

    var body: some View {
        NavigationStack {
            Form {
                TextField("Project Name", text: $name)
                    .textInputAutocapitalization(.words)
                TextField("Target Amount", text: $targetAmountText)
                    .keyboardType(.decimalPad)
            }
            .navigationTitle("Edit Project")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        var updated = project
                        updated.name = name.trimmingCharacters(in: .whitespacesAndNewlines)
                        updated.targetAmount = targetAmount
                        viewModel.updateProject(updated)
                        dismiss()
                    }
                    .disabled(!isValid)
                }
            }
        }
    }
}
