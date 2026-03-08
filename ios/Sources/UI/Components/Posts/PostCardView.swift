import SwiftUI

struct PostCardView: View {
    let post: Post
    let onOpenComments: () -> Void

    @State private var isPressed: Bool = false
    @State private var dragOffset: CGSize = .zero

    var body: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 10) {
                    Circle()
                        .fill(.white.opacity(0.20))
                        .frame(width: 36, height: 36)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(post.author?.displayName ?? "User")
                            .font(.headline)
                        Text(relativeTime(post.createdAt))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()
                }

                if !post.text.isEmpty {
                    Text(post.text)
                        .font(.body)
                        .foregroundStyle(.primary)
                }

                HStack(spacing: 18) {
                    ActionPill(title: "\(post.likesCount)", systemImage: "heart")
                    Button(action: onOpenComments) {
                        ActionPill(title: "\(post.commentsCount)", systemImage: "bubble.right")
                    }
                    ActionPill(title: "\(post.savesCount)", systemImage: "bookmark")
                    ActionPill(title: "\(post.repostsCount)", systemImage: "arrow.2.squarepath")
                    Spacer(minLength: 0)
                }
            }
        }
        .scaleEffect(isPressed ? 0.98 : 1.0)
        .offset(dragOffset)
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { value in
                    dragOffset = CGSize(width: value.translation.width * 0.18, height: value.translation.height * 0.12)
                }
                .onEnded { _ in
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                        dragOffset = .zero
                    }
                }
        )
        .onLongPressGesture(minimumDuration: 0.12, pressing: { pressing in
            withAnimation(.spring(response: 0.25, dampingFraction: 0.85)) {
                isPressed = pressing
            }
        }, perform: {})
    }

    private func relativeTime(_ date: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: date, relativeTo: Date())
    }
}

private struct ActionPill: View {
    let title: String
    let systemImage: String

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: systemImage)
                .font(.system(size: 13, weight: .semibold))
            Text(title)
                .font(.system(size: 13, weight: .semibold))
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 7)
        .background(
            Capsule(style: .continuous)
                .fill(.white.opacity(0.10))
        )
        .overlay(
            Capsule(style: .continuous)
                .strokeBorder(.white.opacity(0.10), lineWidth: 1)
        )
    }
}
