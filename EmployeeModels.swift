import Foundation

// MARK: - Models for Employee Tickets and Dashboard

struct MyTicketsRequest: Encodable {
    let user_id: Int
}

struct MyTicketsResponse: Codable {
    let status: Bool
    let message: String
    let data: MyTicketsData
}

struct MyTicketsData: Codable {
    let user: User
    let count: Int
    let tickets: [EmployeeTicket]
}

struct EmployeeTicket: Codable, Identifiable {
    let id: Int
    let title: String
    let description: String
    let category: String
    let priority: String
    let status: String
    let created_at: String
}