import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            HomeFeedScreen()
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            SearchScreen()
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }

            CreatePostScreen()
                .tabItem {
                    Label("Create", systemImage: "plus.circle")
                }

            ProfileScreen()
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
        }
    }
}
