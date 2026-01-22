import Foundation
import SwiftUI
import Combine

class EmployeeDashboardViewModel: ObservableObject {

    // MARK: - UI State
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var tickets: [EmployeeTicket] = []

    // MARK: - Fetch My Tickets
    func fetchMyTickets(userId: Int, completion: @escaping (_ success: Bool, _ message: String?) -> Void) {

        isLoading = true
        errorMessage = nil

        let body = MyTicketsRequest(user_id: userId)

        NetworkManager.shared.request(
            urlString: API.myTickets,
            method: .post,
            body: body
        ) { [weak self] (result: Result<MyTicketsResponse, Error>) in

            guard let self = self else { return }
            self.isLoading = false

            switch result {
            case .success(let response):
                if response.status {
                    self.tickets = response.data.tickets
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