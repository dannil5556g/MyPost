import SwiftUI

struct SearchScreen: View {
    @State private var query: String = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                TextField("Search users, posts, tags", text: $query)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal, 16)

                Spacer()

                Text("Search is local demo for now")
                    .foregroundStyle(.secondary)

                Spacer()
            }
            .navigationTitle("Search")
        }
    }
}
