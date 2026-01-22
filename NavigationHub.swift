import SwiftUI

struct NavigationHubView: View {
    enum Route: Hashable {
        case adminList
        case employeeList
        case itSupportList
        case settings
    }

    @State private var path: [Route] = []

    var body: some View {
        NavigationStack(path: $path) {
            List {
                Section(header: Text("Roles")) {
                    Button("Admin Screens") { path.append(.adminList) }
                    Button("Employee Screens") { path.append(.employeeList) }
                    Button("IT Support Screens") { path.append(.itSupportList) }
                }

                Section(header: Text("App")) {
                    Button("Settings") { path.append(.settings) }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Navigation Hub")
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .adminList:
                    AdminListView()
                case .employeeList:
                    EmployeeListView()
                case .itSupportList:
                    ITSupportListView()
                case .settings:
                    SettingsView()
                }
            }
        }
    }
}

/* Placeholder destination views — replace with your real screens */
private struct AdminListView: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        VStack(spacing: 16) {
            Text("Admin Screens")
                .font(.title2).bold()
            Text("Replace these placeholder views with your actual admin screens.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            Button("Back") { dismiss() }
        }
        .padding()
        .navigationTitle("Admin")
    }
}

private struct EmployeeListView: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        VStack(spacing: 16) {
            Text("Employee Screens")
                .font(.title2).bold()
            Text("Replace with your employee-related screens.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            Button("Back") { dismiss() }
        }
        .padding()
        .navigationTitle("Employee")
    }
}

private struct ITSupportListView: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        VStack(spacing: 16) {
            Text("IT Support Screens")
                .font(.title2).bold()
            Text("Replace with your IT support screens.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            Button("Back") { dismiss() }
        }
        .padding()
        .navigationTitle("IT Support")
    }
}

private struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        VStack(spacing: 16) {
            Text("Settings")
                .font(.title2).bold()
            Text("App-level settings and preferences.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            Button("Back") { dismiss() }
        }
        .padding()
        .navigationTitle("Settings")
    }
}

/* Preview */
struct NavigationHubView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationHubView()
    }
}
