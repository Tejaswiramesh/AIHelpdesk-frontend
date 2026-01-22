import Foundation
import SwiftUI
import Combine

class AdminAnalyticsViewModel: ObservableObject {

    // MARK: - UI State
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var analyticsData: AdminAnalyticsData?

    // MARK: - Fetch Analytics Data
    func fetchAnalyticsData(completion: @escaping (_ success: Bool, _ message: String?) -> Void) {

        isLoading = true
        errorMessage = nil

        NetworkManager.shared.request(
            urlString: API.adminAnalytics,
            method: .get
        ) { [weak self] (result: Result<AdminAnalyticsResponse, Error>) in

            guard let self = self else { return }
            self.isLoading = false

            switch result {
            case .success(let response):
                if response.status {
                    self.analyticsData = response.data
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
struct AdminAnalyticsResponse: Codable {
    let status: Bool
    let message: String
    let data: AdminAnalyticsData
}

struct AdminAnalyticsData: Codable {
    let tickets: [String: Int]
    let users: [String: Int]
    let sla_breached: Int
}