import Foundation
import SwiftUI
import Combine

class AdminConfigViewModel: ObservableObject {

    // MARK: - UI State
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    // MARK: - Update Config
    func updateConfig(defaultSlaHours: Int, notificationsEnabled: Bool, autoResolutionEnabled: Bool, completion: @escaping (_ success: Bool, _ message: String?) -> Void) {

        isLoading = true
        errorMessage = nil

        let body = AdminConfigRequest(
            default_sla_hours: defaultSlaHours,
            notifications_enabled: notificationsEnabled,
            auto_resolution_enabled: autoResolutionEnabled
        )

        NetworkManager.shared.request(
            urlString: API.adminConfig,
            method: .post,
            body: body
        ) { [weak self] (result: Result<AdminConfigResponse, Error>) in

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
struct AdminConfigRequest: Encodable {
    let default_sla_hours: Int
    let notifications_enabled: Bool
    let auto_resolution_enabled: Bool
}

struct AdminConfigResponse: Codable {
    let status: Bool
    let message: String
    let data: AdminConfigData
}

struct AdminConfigData: Codable {
    let default_sla_hours: Int
    let notifications_enabled: Bool
    let auto_resolution_enabled: Bool
}