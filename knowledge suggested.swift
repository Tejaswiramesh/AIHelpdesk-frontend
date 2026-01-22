import SwiftUI

struct SuggestedKnowledgeView: View {

    @Environment(\.dismiss) private var dismiss   // 👈 Back action

    var body: some View {
        VStack(spacing: 16) {

            // MARK: - Custom Navigation Bar WITH BACK BUTTON
            HStack {

                // 🔙 Back Button
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.black)
                }

                Spacer()

                Text("Suggested for You")
                    .font(.system(size: 18, weight: .semibold))

                Spacer()

                // Placeholder for alignment
                Color.clear
                    .frame(width: 20, height: 20)
            }
            .padding(.horizontal)
            .padding(.top, 12)

            // MARK: - AI Curated Banner
            HStack(spacing: 10) {
                Image(systemName: "sparkles")
                    .foregroundColor(.blue)

                Text("Curated by Bujji based on your activity")
                    .font(.system(size: 14))
                    .foregroundColor(.blue)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.blue.opacity(0.08))
            .cornerRadius(12)
            .padding(.horizontal)

            // MARK: - Suggested Articles List
            VStack(spacing: 12) {

                SuggestedArticleRow(
                    title: "Troubleshooting VPN Latency",
                    subtitle: "Based on your recent \"Network\" tickets"
                )

                SuggestedArticleRow(
                    title: "Outlook Search Not Working",
                    subtitle: "Trending in your department"
                )

                SuggestedArticleRow(
                    title: "Requesting New Software",
                    subtitle: "You viewed \"Software\" category"
                )
            }
            .padding(.horizontal)

            Spacer()
        }
        .background(Color.white)
        .navigationBarHidden(true)   // keep custom header
    }
}

//////////////////////////////////////////////////////////////
// MARK: - Suggested Article Row Component
//////////////////////////////////////////////////////////////

struct SuggestedArticleRow: View {

    let title: String
    let subtitle: String

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {

                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.black)

                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }

            Spacer()

        }
        .padding()
        .background(Color.gray.opacity(0.06))
        .cornerRadius(14)
    }
}

//////////////////////////////////////////////////////////////
// MARK: - Preview
//////////////////////////////////////////////////////////////

#Preview {
    SuggestedKnowledgeView()
}
