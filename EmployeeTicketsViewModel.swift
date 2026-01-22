import Foundation
import SwiftUI
import Combine

enum TicketFilter: String {
    case all = "All"
    case open = "Open"
    case closed = "Closed"
}

class EmployeeTicketsViewModel: ObservableObject {

    // MARK: - UI State
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var tickets: [EmployeeTicket] = []
    @Published var selectedFilter: TicketFilter = .all

    private var notificationObserver: NSObjectProtocol?

    init() {
        // Listen for ticket creation notifications
        notificationObserver = NotificationCenter.default.addObserver(
            forName: Notification.Name("TicketCreated"),
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.fetchMyTickets(userId: 1) { _, _ in }
        }
    }

    deinit {
        if let observer = notificationObserver {
            NotificationCenter.default.removeObserver(observer)
        }
    }

    var filteredTickets: [EmployeeTicket] {
        tickets.filter { ticket in
            switch selectedFilter {
            case .all:
                return true
            case .open:
                return ticket.status.lowercased() != "closed"
            case .closed:
                return ticket.status.lowercased() == "closed"
            }
        }
    }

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