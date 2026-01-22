import Foundation
import SwiftUI
import Combine

class EmployeeProfileViewModel: ObservableObject {

    // MARK: - UI State
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var profile: EmployeeProfile?

    // MARK: - Fetch Profile
    func fetchProfile(userId: Int, completion: @escaping (_ success: Bool, _ message: String?) -> Void) {

        isLoading = true
        errorMessage = nil

        let body = ProfileRequest(user_id: userId)

        NetworkManager.shared.request(
            urlString: API.userProfile,
            method: .post,
            body: body
        ) { [weak self] (result: Result<ProfileResponse, Error>) in

            guard let self = self else { return }
            self.isLoading = false

            switch result {
            case .success(let response):
                if response.status {
                    self.profile = response.data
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
struct ProfileRequest: Encodable {
    let user_id: Int
}

struct ProfileResponse: Codable {
    let status: Bool
    let message: String
    let data: EmployeeProfile
}

struct EmployeeProfile: Codable {
    let id: Int
    let name: String
    let email: String
    let role: String
    let department: String?
    let created_at: String
}