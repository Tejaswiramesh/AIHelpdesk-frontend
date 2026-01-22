import SwiftUI

struct SupportAIInsightsView: View {

    // ✅ ADD STATE
    @State private var goToResolution = false

    var body: some View {
        VStack(spacing: 0) {

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // MARK: - Header
                    Text("Bujji Analysis")
                        .font(.system(size: 18, weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.top, 16)

                    // MARK: - Root Cause Analysis
                    VStack(alignment: .leading, spacing: 12) {

                        HStack(spacing: 8) {
                            Image(systemName: "sparkles")
                                .foregroundColor(.purple)

                            Text("Root Cause Analysis")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.purple)
                        }

                        Text("""
The issue "Server Downtime" correlates with recent deployment #4421.
Logs indicate a memory leak in the authentication service.
""")
                        .font(.system(size: 14))
                        .foregroundColor(.purple.opacity(0.8))
                    }
                    .padding()
                    .background(Color.purple.opacity(0.08))
                    .cornerRadius(16)
                    .padding(.horizontal, 20)

                    // MARK: - Suggested Resolution
                    VStack(alignment: .leading, spacing: 12) {

                        Text("Suggested Resolution")
                            .font(.system(size: 16, weight: .semibold))

                        VStack(alignment: .leading, spacing: 10) {
                            bulletPoint("Rollback deployment #4421 immediately.")
                            bulletPoint("Restart Auth Service on Node 3.")
                            bulletPoint("Check memory usage metrics.")
                        }
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                    }
                    .padding(.horizontal, 20)

                    Spacer(minLength: 80)
                }
            }

            // MARK: - Apply Resolution Button (✅ FIXED)
            Button(action: {
                goToResolution = true
            }) {
                Text("Apply Resolution")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.blue)
                    .cornerRadius(14)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 16)
            }
        }
        .background(Color.white)
        .navigationTitle("Resolved Ticket")
        .navigationBarTitleDisplayMode(.inline)

        // ✅ NAVIGATION
        .navigationDestination(isPresented: $goToResolution) {
            SupportResolutionView()
        }
    }

    private func bulletPoint(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 8) {
            Text("•")
                .font(.system(size: 16, weight: .bold))
            Text(text)
        }
    }
}

#Preview {
        SupportAIInsightsView()
}
