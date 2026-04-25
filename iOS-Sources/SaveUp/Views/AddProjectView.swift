import SwiftUI

struct AddProjectView: View {
    @ObservedObject var viewModel: ProjectsViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var targetAmountText = ""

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
            .navigationTitle("Add Project")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.addProject(
                            name: name.trimmingCharacters(in: .whitespacesAndNewlines),
                            targetAmount: targetAmount
                        )
                        dismiss()
                    }
                    .disabled(!isValid)
                }
            }
        }
    }
}
