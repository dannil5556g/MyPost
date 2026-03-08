import SwiftUI

struct RootTabView: View {
    @State private var activeTab: Tab = .home
    @State private var showCreatePost = false
    
    enum Tab {
        case home, search, profile
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch activeTab {
                case .home:
                    HomeFeedScreen()
                case .search:
                    SearchScreen()
                case .profile:
                    ProfileScreen()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            // Custom Tab Bar
            HStack {
                TabItem(icon: "house.fill", label: "Home", isActive: activeTab == .home) {
                    activeTab = .home
                }
                
                TabItem(icon: "magnifyingglass", label: "Search", isActive: activeTab == .search) {
                    activeTab = .search
                }
                
                // Floating Action Button Placeholder
                Spacer().frame(width: 60)
                
                TabItem(icon: "person.fill", label: "Profile", isActive: activeTab == .profile) {
                    activeTab = .profile
                }
            }
            .padding(.horizontal, 25)
            .padding(.top, 15)
            .padding(.bottom, 34)
            .background(
                VisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterialDark))
                    .overlay(Rectangle().fill(Color.white.opacity(0.05)).frame(height: 1), alignment: .top)
            )
            
            // Real Floating Button
            Button {
                showCreatePost = true
            } label: {
                ZStack {
                    Circle()
                        .fill(LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(width: 56, height: 56)
                        .shadow(color: .blue.opacity(0.3), radius: 10, y: 5)
                    
                    Image(systemName: "plus")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                }
            }
            .offset(y: -50)
            .fullScreenCover(isPresented: $showCreatePost) {
                CreatePostScreen()
            }
        }
        .ignoresSafeArea(.all, edges: .bottom)
    }
}

struct TabItem: View {
    let icon: String
    let label: String
    let isActive: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 22))
                Text(label)
                    .font(.system(size: 10, weight: .medium))
            }
            .foregroundColor(isActive ? .blue : .white.opacity(0.4))
            .frame(maxWidth: .infinity)
        }
    }
}
