import SwiftUI

struct AdminAnalyticsView: View {

    @StateObject private var viewModel = AdminAnalyticsViewModel()

    var body: some View {
        VStack(spacing: 0) {

            ScrollView {
                VStack(spacing: 24) {

                    // MARK: - Tickets by Category
                    VStack(alignment: .leading, spacing: 16) {

                        Text("Tickets by Status")
                            .font(.system(size: 16, weight: .semibold))

                        if let tickets = viewModel.analyticsData?.tickets {
                            let maxCount = tickets.values.max() ?? 1
                            HStack(alignment: .bottom, spacing: 16) {
                                ForEach(tickets.sorted(by: { $0.key < $1.key }), id: \.key) { status, count in
                                    barItem(value: Double(count) / Double(maxCount), label: status, color: Color.blue.opacity(0.8), percent: "\(count)")
                                }
                            }
                            .frame(height: 180)
                        } else {
                            Text("Loading...")
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )
                    .padding(.horizontal, 20)

                    // MARK: - Resolution Time Trend
                    VStack(alignment: .leading, spacing: 16) {

                        Text("Resolution Time Trend")
                            .font(.system(size: 16, weight: .semibold))

                        RoundedRectangle(cornerRadius: 12)
                            .stroke(style: StrokeStyle(lineWidth: 1, dash: [6]))
                            .foregroundColor(Color.gray.opacity(0.4))
                            .frame(height: 140)
                            .overlay(
                                Text("Line Chart Visualization")
                                    .font(.system(size: 13))
                                    .foregroundColor(.gray)
                            )
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )
                    .padding(.horizontal, 20)

                    Spacer(minLength: 40)
                }
                .padding(.top, 24)
            }
        }
        .background(Color.white)
        .onAppear {
            viewModel.fetchAnalyticsData { success, message in
                if !success {
                    // Handle error
                }
            }
        }
    }

    // MARK: - Bar Item
    private func barItem(
        value: CGFloat,
        label: String,
        color: Color,
        percent: String
    ) -> some View {

        VStack(spacing: 8) {

            Text(percent)
                .font(.system(size: 12, weight: .medium))

            RoundedRectangle(cornerRadius: 8)
                .fill(color)
                .frame(height: value * 120)

            Text(label)
                .font(.system(size: 12))
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity, alignment: .bottom)
    }
}
