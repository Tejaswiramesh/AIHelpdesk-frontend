import Foundation
import SwiftUI
import Combine

class AdminAddUserViewModel: ObservableObject {

    // MARK: - UI State
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    // MARK: - Register User
    func registerUser(name: String, email: String, password: String, role: String, completion: @escaping (_ success: Bool, _ message: String?) -> Void) {

        // Validation
        guard !name.isEmpty, !email.isEmpty, !password.isEmpty, !role.isEmpty else {
            let msg = "All fields are required"
            errorMessage = msg
            completion(false, msg)
            return
        }

        isLoading = true
        errorMessage = nil

        // Normalize role: replace space with underscore
        let normalizedRole = role.replacingOccurrences(of: " ", with: "_")

        let body = RegisterRequest(
            name: name,
            email: email,
            password: password,
            role: normalizedRole
        )

        NetworkManager.shared.request(
            urlString: API.register,
            method: .post,
            body: body
        ) { [weak self] (result: Result<RegisterResponse, Error>) in

            guard let self = self else { return }
            self.isLoading = false

            switch result {
            case .success(let response):
                if response.status {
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
struct RegisterRequest: Encodable {
    let name: String
    let email: String
    let password: String
    let role: String
}

struct RegisterResponse: Codable {
    let status: Bool
    let message: String
}