import SwiftUI

struct KnowledgeView: View {

    @State private var searchText: String = ""
    @State private var goToSuggestions = false
    
    @Binding var path:NavigationPath

    var body: some View {
       
            VStack(spacing: 0) {

                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {

                        // MARK: - Header
                        HStack {
                            Spacer()
                            Text("Knowledge Base")
                                .font(.system(size: 18, weight: .semibold))
                            Spacer()
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 16)

                        // MARK: - Search Bar
                        TextField("Search articles...", text: $searchText)
                            .padding()
                            .background(Color.gray.opacity(0.12))
                            .cornerRadius(14)
                            .padding(.horizontal, 24)

                        // MARK: - Suggested Card (CLICKABLE)
                        Button {
                            path.append(AppRoute.suggestion)
                        } label: {
                            VStack(alignment: .leading, spacing: 12) {

                                HStack(spacing: 8) {
                                    Image(systemName: "book")
                                        .foregroundColor(.white)
                                    Text("Suggested for You")
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(.white)
                                }

                                Text("Based on your recent tickets, we found articles that might help.")
                                    .font(.system(size: 14))
                                    .foregroundColor(.white.opacity(0.9))

                                HStack {
                                    Text("View Suggestions")
                                        .font(.system(size: 14, weight: .semibold))
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                }
                                .foregroundColor(.white)
                            }
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: [Color.blue, Color.blue.opacity(0.85)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .cornerRadius(18)
                            .shadow(color: Color.blue.opacity(0.25), radius: 10, y: 6)
                        }
                        .buttonStyle(.plain)
                        .padding(.horizontal, 24)

                        // MARK: - Browse Categories
                        Text("Browse Categories")
                            .font(.system(size: 18, weight: .semibold))
                            .padding(.horizontal, 24)

                        LazyVGrid(
                            columns: [GridItem(.flexible()), GridItem(.flexible())],
                            spacing: 16
                        ) {
                            categoryCard(title: "Hardware", count: "12 articles")
                            categoryCard(title: "Software", count: "24 articles")
                            categoryCard(title: "Network", count: "8 articles")
                            categoryCard(title: "Security", count: "15 articles")
                        }
                        .padding(.horizontal, 24)

                        Spacer(minLength: 20)
                    }
                
            }
            
        }
    }

    // MARK: - Components

    private func categoryCard(title: String, count: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
            Text(count)
                .font(.system(size: 13))
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }
}

