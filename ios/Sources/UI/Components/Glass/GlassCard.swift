import SwiftUI

struct GlassViewModifier: ViewModifier {
    var cornerRadius: CGFloat = 24
    var opacity: Double = 0.1
    var blurRadius: CGFloat = 20
    
    func body(content: Content) -> some View {
        content
            .background(
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(Color.white.opacity(opacity))
                    
                    VisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterialDark))
                        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                }
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [
                                .white.opacity(0.3),
                                .white.opacity(0.1),
                                .black.opacity(0.1),
                                .white.opacity(0.1)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            )
            .shadow(color: Color.black.opacity(0.15), radius: 15, x: 0, y: 10)
    }
}

struct VisualEffectView: UIViewRepresentable {
    var effect: UIVisualEffect?
    func makeUIView(context: Context) -> UIVisualEffectView { UIVisualEffectView() }
    func updateUIView(_ uiView: UIVisualEffectView, context: Context) { uiView.effect = effect }
}

extension View {
    func liquidGlass(cornerRadius: CGFloat = 24, opacity: Double = 0.1) -> some View {
        self.modifier(GlassViewModifier(cornerRadius: cornerRadius, opacity: opacity))
    }
}
