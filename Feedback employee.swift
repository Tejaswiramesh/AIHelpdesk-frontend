import SwiftUI

struct EmployeeFeedbackView: View {

    @State private var rating: Int = 0
    @State private var comments: String = ""

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Header
            Text("Rate Service")
                .font(.system(size: 18, weight: .semibold))
                .padding(.top, 16)

            Spacer()

            VStack(spacing: 16) {

                // MARK: - Title
                Text("How was your experience?")
                    .font(.system(size: 18, weight: .semibold))

                Text("Rate the support provided by Rahul Sharma")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)

                // MARK: - Star Rating
                HStack(spacing: 12) {
                    ForEach(1...5, id: \.self) { index in
                        Image(systemName: index <= rating ? "star.fill" : "star")
                            .font(.system(size: 28))
                            .foregroundColor(.yellow)
                            .onTapGesture {
                                rating = index
                            }
                    }
                }
                .padding(.top, 8)

                // MARK: - Comments
                TextEditor(text: $comments)
                    .frame(height: 120)
                    .padding(8)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                    )
                    .overlay(
                        Group {
                            if comments.isEmpty {
                                Text("Any additional comments? (Optional)")
                                    .foregroundColor(.gray.opacity(0.6))
                                    .padding(.horizontal, 12)
                                    .padding(.top, 12)
                            }
                        },
                        alignment: .topLeading
                    )
                    .padding(.top, 16)
            }
            .padding(.horizontal, 24)

            Spacer()

            // MARK: - Submit Button
            Button(action: {
                // TODO: Submit feedback
            }) {
                Text("Submit Feedback")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(rating == 0 ? Color.gray : Color.blue)
                    .cornerRadius(14)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 24)
            }
            .disabled(rating == 0)
        }
        .background(Color.white)
        .navigationBarHidden(true)
    }
}

#Preview {
    EmployeeFeedbackView()
}
