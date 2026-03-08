import SwiftUI
import SwiftData

struct HomeFeedScreen: View {
    @Query(sort: \Post.createdAt, order: .reverse) private var posts: [Post]
    @Environment(\.modelContext) private var modelContext

    @State private var isCommentsPresented: Bool = false
    @State private var selectedPost: Post?

    var body: some View {
        NavigationStack {
            ZStack {
                // Background Gradient
                Color.black.ignoresSafeArea()
                
                ScrollView {
                    LazyVStack(spacing: 20) {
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
                    .padding(.top, 20)
                    .padding(.bottom, 100)
                }
            }
            .navigationTitle("MyPost")
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(VisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterialDark)), for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        seedIfNeeded()
                    } label: {
                        Image(systemName: "sparkles")
                            .foregroundColor(.blue)
                    }
                }
            }
            .sheet(isPresented: $isCommentsPresented) {
                if let selectedPost {
                    CommentsSheet(post: selectedPost)
                        .presentationDetents([.medium, .large])
                        .presentationDragIndicator(.visible)
                        .presentationBackgroundInteraction(.enabled)
                }
            }
        }
    }

    private func seedIfNeeded() {
        guard posts.isEmpty else { return }

        let me = UserProfile(username: "mypost", displayName: "MyPost Official", bio: "Building the future of social networks.")
        modelContext.insert(me)

        let p1 = Post(text: "Welcome to MyPost! This is the Liquid Glass UI you were looking for. Smooth, blurry, and native. ✨", author: me)
        let p2 = Post(text: "Try dragging this card or swiping it to the left to see Telegram-style gestures in action! 🚀", author: me)
        p2.mediaFileName = "demo_image"
        
        modelContext.insert(p1)
        modelContext.insert(p2)

        try? modelContext.save()
    }
}
