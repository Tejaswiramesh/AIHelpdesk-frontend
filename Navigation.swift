import SwiftUI

// MARK: - App Routes (GLOBAL)
enum AppRoute: Hashable {
    case onboard
    case terms
    case login
    case forgotPassword
    case employeedashboard
    case ITdashboard
    case adminDashboard
    case suggestion
    case aiCategory       // ✅ USED
    case aiPriority       // ✅ USED
    case raiseTicket      // ✅ NEW: explicit route to RaiseTicketView
}

// MARK: - Root Navigation Flow
struct NavigationViewFlow: View {

    @State private var path = NavigationPath()

    var body: some View {

        NavigationStack(path: $path) {

            GetStartView(path: $path)

                .navigationDestination(for: AppRoute.self) { route in
                    switch route {

                    case .onboard:
                        OnboardingView(path: $path)

                    case .login:
                        LoginView(path: $path)

                    // Signup removed — account creation is admin-only

                    case .terms:
                        TermsView(path: $path)

                    case .forgotPassword:
                        ForgotPasswordView(path: $path)

                    case .ITdashboard:
                        SupportTabView(path: $path)

                    case .adminDashboard:
                        AdminTabView(path: $path)

                    case .employeedashboard:
                        EmployeeTabView(path: $path)

                    case .suggestion:
                        SuggestedKnowledgeView()

                    case .aiCategory:
                        AICategoryView(path: $path)   // ✅ MISSING CASE FIXED

                    case .raiseTicket:
                        RaiseTicketView(path: $path)

                    case .aiPriority:
                        AIPriorityView(path: $path)   // ✅ ALREADY CORRECT
                    }
                }
            }
            .onReceive(NotificationCenter.default.publisher(for: Notification.Name("LogoutRequested"))) { _ in
                // Reset navigation and show login on logout
                path = NavigationPath()
                path.append(AppRoute.login)
            }
            .onReceive(NotificationCenter.default.publisher(for: Notification.Name("NavigateToITDashboard"))) { _ in
                // Reset navigation and show IT dashboard after ticket close
                path = NavigationPath()
                path.append(AppRoute.ITdashboard)
            }
    }
}
