import SwiftUI

struct ProjectDetailView: View {
    let projectId: UUID
    @ObservedObject var viewModel: ProjectsViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var showAddMoney = false
    @State private var showEditProject = false
    @State private var showDeleteConfirmation = false

    private static let currencyFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = 2
        return formatter
    }()

    var body: some View {
        Group {
            if let project = viewModel.project(id: projectId) {
                content(project: project)
            } else {
                VStack(spacing: 8) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.title)
                        .foregroundStyle(.secondary)
                    Text("Project not found")
                        .foregroundStyle(.secondary)
                }
            }
        }
    }

    private func content(project: Project) -> some View {
        ScrollView {
            VStack(spacing: 24) {
                ProgressAmountView(
                    currentAmount: project.currentAmount,
                    targetAmount: project.targetAmount,
                    progress: project.progress
                )
                .frame(width: 240, height: 240)
                .padding(.top, 12)

                Button {
                    showAddMoney = true
                } label: {
                    Label("Add Money", systemImage: "plus.circle.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)

                contributionsSection(projectId: project.id)
            }
            .padding()
        }
        .navigationTitle(project.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Menu {
                    Button {
                        showEditProject = true
                    } label: {
                        Label("Edit", systemImage: "pencil")
                    }

                    Button(role: .destructive) {
                        showDeleteConfirmation = true
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
        .sheet(isPresented: $showAddMoney) {
            AddMoneyView(projectId: project.id, viewModel: viewModel)
        }
        .sheet(isPresented: $showEditProject) {
            EditProjectView(project: project, viewModel: viewModel)
        }
        .alert("Delete Project?", isPresented: $showDeleteConfirmation) {
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive) {
                viewModel.deleteProject(project)
                dismiss()
            }
        } message: {
            Text("This will remove the project and its contribution history.")
        }
    }

    private func contributionsSection(projectId: UUID) -> some View {
        let items = viewModel.contributions(for: projectId)

        return VStack(alignment: .leading, spacing: 8) {
            Text("Recent Contributions")
                .font(.headline)

            if items.isEmpty {
                Text("No contributions yet")
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, 8)
            } else {
                ForEach(items.prefix(15)) { item in
                    HStack {
                        Text(item.date, style: .date)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text(Self.currencyFormatter.string(from: NSNumber(value: item.amount)) ?? "$0")
                            .fontWeight(.semibold)
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
