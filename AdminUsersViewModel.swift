import Foundation
import SwiftUI
import Combine

class AdminUsersViewModel: ObservableObject {

    // MARK: - UI State
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var users: [Employee] = []

    // MARK: - Fetch Users
    func fetchUsers(completion: @escaping (_ success: Bool, _ message: String?) -> Void) {

        isLoading = true
        errorMessage = nil

        NetworkManager.shared.request(
            urlString: API.listUsers,
            method: .get
        ) { [weak self] (result: Result<ListUsersResponse, Error>) in

            guard let self = self else { return }
            self.isLoading = false

            switch result {
            case .success(let response):
                if response.status {
                    self.users = response.data.employees
                    completion(true, response.message)
                } else {
                    self.errorMessage = response.message
                    completion(false, response.message)
                }

            case .failure(let error):
                self.errorMessage = error.localizedDescription
                completion(false, error.localizedDescription)
            }
        }
    }
}

// MARK: - Models
struct ListUsersResponse: Codable {
    let status: Bool
    let message: String
    let data: ListUsersData
}

struct ListUsersData: Codable {
    let count: Int
    let employees: [Employee]
}

struct Employee: Codable, Identifiable {
    let id: Int
    let name: String
    let email: String
    let role: String
    let department: String?
    let created_at: String?
}