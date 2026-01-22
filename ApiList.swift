import Foundation

struct API {

    static let baseURL = "http://10.187.41.158/AIdesk360"

    // AUTH
    static let login = "\(baseURL)/auth/login.php"
    static let register = "\(baseURL)/auth/register.php"
    static let forgotPassword = "\(baseURL)/auth/forgot_password.php"

    // TICKETS
    static let createTicket = "\(baseURL)/tickets/create.php"

    // ADMIN
    static let adminDashboard = "\(baseURL)/admin/admin_dashboard.php"
    static let adminAnalytics = "\(baseURL)/admin/admin_analytics.php"
    static let adminUsers = "\(baseURL)/admin/admin_users.php"
    static let adminConfig = "\(baseURL)/admin/admin_config.php"
    static let adminNotifications = "\(baseURL)/admin/admin_notifications.php"
    static let adminProfile = "\(baseURL)/admin/admin_profile.php"
    static let adminSLA = "\(baseURL)/admin/admin_sla.php"
    static let listUsers = "\(baseURL)/users/list_employees.php"

    // TICKETS
    static let myTickets = "\(baseURL)/tickets/my_tickets.php"
    static let ticketDetails = "\(baseURL)/tickets/details.php"

    // USERS
    static let userProfile = "\(baseURL)/users/profile.php"
}
