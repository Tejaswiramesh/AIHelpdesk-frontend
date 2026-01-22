import Foundation
import SwiftUI
import Combine



class LoginViewModel: ObservableObject {

  

    // MARK: - UI State
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var isLoggedIn: Bool = false
    @Published var user: User?

    // MARK: - Login API
    func login(email:String,password:String,completion: @escaping (_ success: Bool, _ message: String?) -> Void) {

        // Validation
        guard !email.isEmpty, !password.isEmpty else {
            let msg = "Email and password are required"
            errorMessage = msg
            completion(false, msg)
            return
        }

        isLoading = true
        errorMessage = nil

        // ✅ Encodable body (WORKS with your NetworkManager)
        let body = LoginRequest(
            email: email,
            password: password
        )

        NetworkManager.shared.request(
            urlString: API.login,
            method: .post,
            body: body
        ) { [weak self] (result: Result<LoginModel, Error>) in

            guard let self = self else { return }
            self.isLoading = false

            switch result {

            case .success(let response):
                if response.status {
                    self.user = response.data
                    self.isLoggedIn = true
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

struct LoginRequest: Encodable {
    let email: String
    let password: String
}


struct LoginModel:Codable { // Api Result
    

        let status: Bool
        let message: String
        let data: User
    }

    struct User: Codable {
        let id: Int
        let name, email, role: String
}
