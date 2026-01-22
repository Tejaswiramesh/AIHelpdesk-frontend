import Foundation
import SwiftUI
import Combine

class RaiseTicketViewModel: ObservableObject {

    // MARK: - UI State
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    // MARK: - Create Ticket
    func createTicket(title: String, description: String, category: String, priority: String, createdBy: Int, completion: @escaping (_ success: Bool, _ message: String?) -> Void) {

        // Validation
        guard !title.isEmpty, !description.isEmpty, !category.isEmpty, !priority.isEmpty else {
            let msg = "All fields are required"
            errorMessage = msg
            completion(false, msg)
            return
        }

        isLoading = true
        errorMessage = nil

        let body = CreateTicketRequest(
            title: title,
            description: description,
            category: category,
            priority: priority,
            created_by: createdBy
        )

        NetworkManager.shared.request(
            urlString: API.createTicket,
            method: .post,
            body: body
        ) { [weak self] (result: Result<CreateTicketResponse, Error>) in

            guard let self = self else { return }
            self.isLoading = false

            switch result {
            case .success(let response):
                if response.status {
                    completion(true, response.message)
                    // Notify that a ticket was created
                    NotificationCenter.default.post(name: Notification.Name("TicketCreated"), object: nil)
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
struct CreateTicketRequest: Encodable {
    let title: String
    let description: String
    let category: String
    let priority: String
    let created_by: Int
}

struct CreateTicketResponse: Codable {
    let status: Bool
    let message: String
    let data: CreateTicketData?
}

struct CreateTicketData: Codable {
    let ticket: Ticket
}

struct Ticket: Codable {
    let id: Int
    let title: String
    let description: String
    let category: String
    let priority: String
    let status: String
    let created_at: String
    let created_by: CreatedBy
}

struct CreatedBy: Codable {
    let id: Int
    let name: String
    let email: String
}