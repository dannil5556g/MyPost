import SwiftUI
import SwiftData

struct HomeFeedScreen: View {
    @Query(sort: \Post.createdAt, order: .reverse) private var posts: [Post]
    @Environment(\.modelContext) private var modelContext

    @State private var isCommentsPresented: Bool = false
    @State private var selectedPost: Post?

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 14) {
                    ForEach(posts) { post in
                        PostCardView(
                            post: post,
                            onOpenComments: {
                                selectedPost = post
                                isCommentsPresented = true
                            }
                        )
                        .padding(.horizontal, 16)
                    }
                }
                .padding(.top, 12)
            }
            .navigationTitle("MyPost")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        seedIfNeeded()
                    } label: {
                        Image(systemName: "sparkles")
                    }
                }
            }
            .sheet(isPresented: $isCommentsPresented) {
                if let selectedPost {
                    CommentsSheet(post: selectedPost)
                        .presentationDetents([.medium, .large])
                        .presentationDragIndicator(.visible)
                }
            }
        }
    }

    private func seedIfNeeded() {
        guard posts.isEmpty else { return }

        let me = UserProfile(username: "mypost", displayName: "MyPost")
        modelContext.insert(me)

        for i in 0..<12 {
            let post = Post(text: "Demo post #\(i + 1) — smooth glass UI feed.", author: me)
            modelContext.insert(post)
        }

        try? modelContext.save()
    }
}
