import SwiftUI

struct AdminUsersView: View {

    @Environment(\.dismiss) private var dismiss   // 👈 Back action
    @StateObject private var viewModel = AdminUsersViewModel()

    var body: some View {
        
            VStack(spacing: 0) {

                // MARK: - Header WITH BACK BUTTON
                HStack {

                    // 🔙 Back Button
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.black)
                    }

                    Spacer()

                    Text("Users")
                        .font(.system(size: 18, weight: .semibold))

                    Spacer()

                    // placeholder for symmetry
                    Color.clear
                        .frame(width: 20, height: 20)
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {

                        // MARK: - Title + Add Button
                        HStack {
                            Text("All Users (\(viewModel.users.count))")
                                .font(.system(size: 16, weight: .semibold))

                            Spacer()

                            NavigationLink {
                                AdminAddUserView()
                            } label: {
                                Text("Add New")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.blue)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 6)
                                    .background(Color.blue.opacity(0.1))
                                    .cornerRadius(10)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 16)

                        // MARK: - User List
                        VStack(spacing: 16) {
                            ForEach(viewModel.users) { user in
                                userRow(user: user)
                            }
                        }
                        .padding(.horizontal, 20)

                        Spacer(minLength: 40)
                    }
                }
            }
            .background(Color.white)
            .navigationBarHidden(true)   // ✅ keep custom header
            .onAppear {
                viewModel.fetchUsers { success, message in
                    if !success {
                        // Handle error
                    }
                }
            }
        
    }

    // MARK: - User Row
    private func userRow(user: Employee) -> some View {
        HStack(spacing: 16) {

            Circle()
                .fill(Color.gray.opacity(0.15))
                .frame(width: 44, height: 44)
                .overlay(
                    Image(systemName: "person.fill")
                        .foregroundColor(.gray)
                )

            VStack(alignment: .leading, spacing: 6) {
                Text(user.name)
                    .font(.system(size: 15, weight: .semibold))

                Text("\(user.role) • ID: \(user.id)")
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: "ellipsis")
                .rotationEffect(.degrees(90))
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }
}

#Preview {
    AdminUsersView()
}
