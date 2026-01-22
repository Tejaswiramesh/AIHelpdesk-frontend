import SwiftUI

struct RaiseTicketView: View {

    // ✅ Central navigation
    @Binding var path: NavigationPath
    @StateObject private var viewModel = RaiseTicketViewModel()

    @State private var subject: String = ""
    @State private var selectedCategory: String = "Hardware"
    @State private var selectedPriority: String = "Low"
    @State private var description: String = ""

    let categories = ["Hardware", "Software", "Network", "Security"]
    let priorities = ["Low", "Medium", "High"]

    var body: some View {

        VStack(spacing: 0) {

            // MARK: - Header
            HStack {
                Button {
                    // Always go back to Employee Dashboard (don't accidentally pop to login)
                    path = NavigationPath()
                    path.append(AppRoute.employeedashboard)
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.black)
                }

                Spacer()

                Text("Raise Ticket")
                    .font(.system(size: 18, weight: .semibold))

                Spacer()

                // placeholder to keep title centered
                Color.clear.frame(width: 20, height: 20)
            }
            .padding(.top, 16)

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // MARK: - Subject
                    Text("Subject")
                        .font(.system(size: 14, weight: .medium))

                    TextField("Brifly explain the issue ", text: $subject)
                        .padding()
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.gray.opacity(0.3))
                        )

                    // MARK: - Category
                    Text("Category")
                        .font(.system(size: 14, weight: .medium))

                    Picker("Category", selection: $selectedCategory) {
                        ForEach(categories, id: \.self) { category in
                            Text(category)
                        }
                    }
                    .pickerStyle(.menu)
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.gray.opacity(0.3))
                    )

                    // MARK: - Priority
                    Text("Priority")
                        .font(.system(size: 14, weight: .medium))

                    Picker("Priority", selection: $selectedPriority) {
                        ForEach(priorities, id: \.self) { priority in
                            Text(priority)
                        }
                    }
                    .pickerStyle(.menu)
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.gray.opacity(0.3))
                    )

                    // MARK: - Description
                    Text("Description")
                        .font(.system(size: 14, weight: .medium))

                    TextEditor(text: $description)
                        .frame(height: 120)
                        .padding()
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.gray.opacity(0.3))
                        )
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
            }

            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .padding(.horizontal, 20)
            }

            // MARK: - Submit Button
            Button {
                viewModel.createTicket(
                    title: subject,
                    description: description,
                    category: selectedCategory,
                    priority: selectedPriority,
                    createdBy: 1 // TODO: Get from logged in user
                ) { success, message in
                    if success {
                        // Navigate to Employee Dashboard after submitting
                        path = NavigationPath()
                        path.append(AppRoute.employeedashboard)
                    } else {
                        // Error already shown in viewModel
                    }
                }
            } label: {
                if viewModel.isLoading {
                    ProgressView()
                        .frame(height: 54)
                } else {
                    Text("Submit Ticket")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(Color.blue)
                        .cornerRadius(16)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
            .disabled(viewModel.isLoading)
        }
        .background(Color.white)
        .navigationBarBackButtonHidden(true)
    }
}
