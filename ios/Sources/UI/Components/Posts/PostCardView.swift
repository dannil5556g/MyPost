import SwiftUI

struct PostCardView: View {
    let post: Post
    let onOpenComments: () -> Void

    @State private var isPressed: Bool = false
    @State private var dragOffset: CGSize = .zero
    @State private var swipeOffset: CGFloat = 0
    
    var body: some View {
        ZStack(alignment: .trailing) {
            // Background Action (Swipe to save/reply indicator)
            Image(systemName: "arrowshape.turn.up.left.fill")
                .foregroundColor(.blue)
                .font(.system(size: 20, weight: .bold))
                .opacity(Double(swipeOffset / 100))
                .padding(.trailing, 30)

            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 12) {
                    Circle()
                        .fill(LinearGradient(colors: [.blue.opacity(0.3), .purple.opacity(0.3)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(width: 40, height: 40)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        )

                    VStack(alignment: .leading, spacing: 2) {
                        Text(post.author?.displayName ?? "User")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                        Text(relativeTime(post.createdAt))
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.5))
                    }

                    Spacer()
                    
                    Button(action: {}) {
                        Image(systemName: "ellipsis")
                            .foregroundColor(.white.opacity(0.6))
                    }
                }

                if !post.text.isEmpty {
                    Text(post.text)
                        .font(.system(size: 15))
                        .lineSpacing(4)
                        .foregroundColor(.white.opacity(0.9))
                }
                
                // Placeholder for Image/Video
                if post.mediaFileName != nil {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.white.opacity(0.05))
                        .frame(height: 200)
                        .overlay(
                            Image(systemName: "photo")
                                .foregroundColor(.white.opacity(0.2))
                        )
                }

                HStack(spacing: 20) {
                    CustomActionButton(count: post.likesCount, icon: "heart", activeColor: .red)
                    Button(action: onOpenComments) {
                        CustomActionButton(count: post.commentsCount, icon: "bubble.right", activeColor: .blue)
                    }
                    CustomActionButton(count: post.repostsCount, icon: "arrow.2.squarepath", activeColor: .green)
                    Spacer()
                    CustomActionButton(count: nil, icon: "bookmark", activeColor: .yellow)
                }
            }
            .padding(16)
            .liquidGlass()
            .scaleEffect(isPressed ? 0.96 : 1.0)
            .offset(x: swipeOffset)
            .offset(dragOffset)
            .gesture(
                DragGesture(minimumDistance: 10)
                    .onChanged { value in
                        if value.translation.width < 0 {
                            // Swipe Left (Custom action)
                            swipeOffset = value.translation.width
                        } else {
                            // Dragging (Follow finger)
                            dragOffset = CGSize(width: value.translation.width * 0.1, height: value.translation.height * 0.1)
                        }
                    }
                    .onEnded { value in
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                            swipeOffset = 0
                            dragOffset = .zero
                        }
                    }
            )
            .onLongPressGesture(minimumDuration: 0.1) {
                // Action on long press (Menu)
                UIImpactFeedbackGenerator(style: .medium).impactOccurred()
            } pressing: { pressing in
                withAnimation(.easeInOut(duration: 0.2)) {
                    isPressed = pressing
                }
            }
        }
    }

    private func relativeTime(_ date: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: date, relativeTo: Date())
    }
}

struct CustomActionButton: View {
    let count: Int?
    let icon: String
    let activeColor: Color
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .medium))
            if let count = count {
                Text("\(count)")
                    .font(.system(size: 13, weight: .bold))
            }
        }
        .foregroundColor(.white.opacity(0.7))
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color.white.opacity(0.05))
        .clipShape(Capsule())
    }
}
