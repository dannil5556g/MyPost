import SwiftUI
import SwiftData

struct CreatePostScreen: View {
    @Environment(\.modelContext) private var modelContext

    @State private var text: String = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                GlassCard {
                    TextField("What's new?", text: $text, axis: .vertical)
                        .textFieldStyle(.plain)
                        .font(.body)
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)

                Button {
                    publish()
                } label: {
                    Text("Publish")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .fill(.blue.opacity(0.85))
                        )
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, 16)
                .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)

                Spacer()
            }
            .navigationTitle("Create")
        }
    }

    private func publish() {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        let me = fetchOrCreateMe()
        let post = Post(text: trimmed, author: me)
        modelContext.insert(post)
        try? modelContext.save()

        text = ""
    }

    private func fetchOrCreateMe() -> UserProfile {
        let descriptor = FetchDescriptor<UserProfile>()
        if let existing = try? modelContext.fetch(descriptor).first {
            return existing
        }
        let created = UserProfile(username: "mypost", displayName: "MyPost")
        modelContext.insert(created)
        return created
    }
}
