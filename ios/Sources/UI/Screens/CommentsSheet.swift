import SwiftUI
import SwiftData

struct CommentsSheet: View {
    let post: Post

    @Environment(\.modelContext) private var modelContext
    @Query private var comments: [Comment]

    @State private var text: String = ""

    init(post: Post) {
        self.post = post
        _comments = Query(filter: #Predicate<Comment> { c in
            c.post?.id == post.id && c.parentCommentId == nil
        }, sort: \Comment.createdAt, order: .reverse)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 10) {
                        ForEach(comments) { comment in
                            GlassCard {
                                VStack(alignment: .leading, spacing: 6) {
                                    Text(comment.author?.displayName ?? "User")
                                        .font(.headline)
                                    Text(comment.text)
                                        .font(.body)
                                }
                            }
                            .padding(.horizontal, 16)
                        }
                    }
                    .padding(.top, 12)
                }

                Divider().opacity(0.25)

                HStack(spacing: 10) {
                    TextField("Comment...", text: $text, axis: .vertical)
                        .textFieldStyle(.plain)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(.thinMaterial)
                        )

                    Button {
                        addComment()
                    } label: {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.system(size: 24, weight: .semibold))
                    }
                    .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
                .padding(16)
            }
            .navigationTitle("Comments")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func addComment() {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        let author = post.author
        let comment = Comment(text: trimmed, author: author, post: post)
        modelContext.insert(comment)

        post.commentsCount += 1

        try? modelContext.save()
        text = ""
    }
}
