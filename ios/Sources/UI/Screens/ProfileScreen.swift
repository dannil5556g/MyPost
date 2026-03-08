import SwiftUI
import SwiftData

struct ProfileScreen: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var users: [UserProfile]
    @Query(sort: \Post.createdAt, order: .reverse) private var posts: [Post]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    header
                        .padding(.horizontal, 16)
                        .padding(.top, 12)

                    postsGrid
                        .padding(.horizontal, 16)
                }
            }
            .navigationTitle("Profile")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        _ = fetchOrCreateMe()
                    } label: {
                        Image(systemName: "person.badge.plus")
                    }
                }
            }
        }
    }

    private var header: some View {
        let me = users.first
        return GlassCard {
            HStack(spacing: 12) {
                Circle()
                    .fill(.white.opacity(0.20))
                    .frame(width: 54, height: 54)

                VStack(alignment: .leading, spacing: 4) {
                    Text(me?.displayName ?? "MyPost")
                        .font(.title3.weight(.semibold))
                    Text("@\(me?.username ?? "mypost")")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    if let bio = me?.bio, !bio.isEmpty {
                        Text(bio)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer()
            }
        }
    }

    private var postsGrid: some View {
        let cols = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]
        return LazyVGrid(columns: cols, spacing: 10) {
            ForEach(posts) { post in
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(.ultraThinMaterial)
                    .frame(height: 110)
                    .overlay(
                        VStack(alignment: .leading, spacing: 6) {
                            Text(post.text)
                                .font(.caption)
                                .lineLimit(3)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            Spacer(minLength: 0)
                        }
                        .padding(10)
                    )
            }
        }
    }

    private func fetchOrCreateMe() -> UserProfile {
        let descriptor = FetchDescriptor<UserProfile>()
        if let existing = try? modelContext.fetch(descriptor).first {
            return existing
        }
        let created = UserProfile(username: "mypost", displayName: "MyPost")
        modelContext.insert(created)
        try? modelContext.save()
        return created
    }
}
