import SwiftUI
import Combine

struct EmployeeTicketsView: View {

    @StateObject private var viewModel = EmployeeTicketsViewModel()
    @State private var filteredTickets: [EmployeeTicket] = []

    var body: some View {
        VStack(spacing: 0) {
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // MARK: - Header
                    HStack {
                        
                        
                        Spacer()
                        
                        Text("Tickets")
                            .font(.system(size: 18, weight: .semibold))
                        
                        Spacer()
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)
                    
                    // MARK: - Filter Tabs
                    HStack(spacing: 12) {
                        filterTab(title: "All", filter: .all)
                        filterTab(title: "Open", filter: .open)
                        filterTab(title: "Closed", filter: .closed)
                    }
                    .padding(.horizontal, 24)
                    
                    if let errorMessage = viewModel.errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .padding(.horizontal, 24)
                    }
                    
                    // MARK: - Ticket List
                    VStack(spacing: 16) {
                        if filteredTickets.isEmpty {
                            Text("No tickets found")
                                .foregroundColor(.gray)
                                .padding()
                        } else {
                            ForEach(filteredTickets, id: \.id) { ticket in
                                ticketCard(id: "#INC-2024-\(ticket.id)", title: ticket.title, time: formatDate(ticket.created_at))
                            }
                        }
                    }
                    .padding(.horizontal, 24)
                    
                    Spacer(minLength: 20)
                }
            }
            
            
            .padding(.vertical, 10)
        }
        .background(Color.white)
        .onAppear {
            viewModel.fetchMyTickets(userId: 1) { success, message in
                if success {
                    filteredTickets = viewModel.filteredTickets
                }
            }
        }
        .onReceive(viewModel.objectWillChange) {
            filteredTickets = viewModel.filteredTickets
        }
    }
    
    // MARK: - Components
    
    private func filterTab(title: String, filter: TicketFilter) -> some View {
        Button(action: {
            viewModel.selectedFilter = filter
        }) {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(viewModel.selectedFilter == filter ? .black : .gray)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(viewModel.selectedFilter == filter ? Color.white : Color.gray.opacity(0.1))
                .cornerRadius(12)
        }
    }
    
    private func ticketCard(id: String, title: String, time: String) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(id)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
                
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                
                Text(time)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.15), lineWidth: 1)
        )
    }
    
    private func tabItem(icon: String, title: String, isActive: Bool = false) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .foregroundColor(isActive ? .blue : .gray)
            Text(title)
                .font(.system(size: 11))
                .foregroundColor(isActive ? .blue : .gray)
        }
        .frame(maxWidth: .infinity)
    }

    private func formatDate(_ dateString: String) -> String {
        // Simple date formatting - in real app, use proper DateFormatter
        return "Recently" // Placeholder
    }
}

struct EmployeeTicketsView_Previews: PreviewProvider {
    static var previews: some View {
        EmployeeTicketsView()
    }
}
