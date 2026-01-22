import Foundation
import SwiftUI
import Combine

class AdminDashboardViewModel: ObservableObject {

    // MARK: - UI State
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var dashboardData: AdminDashboardData?

    // MARK: - Fetch Dashboard Data
    func fetchDashboardData(completion: @escaping (_ success: Bool, _ message: String?) -> Void) {

        isLoading = true
        errorMessage = nil

        NetworkManager.shared.request(
            urlString: API.adminDashboard,
            method: .get
        ) { [weak self] (result: Result<AdminDashboardResponse, Error>) in

            guard let self = self else { return }
            self.isLoading = false

            switch result {
            case .success(let response):
                if response.status {
                    self.dashboardData = response.data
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
struct AdminDashboardResponse: Codable {
    let status: Bool
    let message: String
    let data: AdminDashboardData
}

struct AdminDashboardData: Codable {
    let totalTickets: Int
    let totalUsers: Int
    let slaBreached: Int
}