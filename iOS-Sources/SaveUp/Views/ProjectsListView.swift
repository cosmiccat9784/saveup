import SwiftUI

struct ProjectsListView: View {
    @StateObject private var viewModel = ProjectsViewModel()
    @State private var showAddProject = false

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.projects.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "banknote")
                            .font(.system(size: 44))
                            .foregroundStyle(.secondary)
                        Text("No Projects Yet")
                            .font(.title3).bold()
                        Text("Tap + to create your first savings project")
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                } else {
                    projectsList
                }
            }
            .navigationTitle("SaveUp")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAddProject = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddProject) {
                AddProjectView(viewModel: viewModel)
            }
        }
    }

    private var projectsList: some View {
        let sortedProjects = viewModel.projects.sorted { $0.createdAt > $1.createdAt }

        return List {
            ForEach(sortedProjects) { project in
                NavigationLink {
                    ProjectDetailView(projectId: project.id, viewModel: viewModel)
                } label: {
                    ProjectRowView(project: project)
                }
            }
            .onDelete { offsets in
                for index in offsets {
                    viewModel.deleteProject(sortedProjects[index])
                }
            }
        }
        .listStyle(.insetGrouped)
    }
}

private struct ProjectRowView: View {
    let project: Project

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(project.name)
                    .font(.headline)
                Text("\(project.progressPercent)% complete")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            CircularProgressView(progress: project.progress, lineWidth: 5)
                .frame(width: 36, height: 36)
        }
        .padding(.vertical, 2)
    }
}
