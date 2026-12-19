import SwiftUI
import WebKit

@main
struct MandavoshkaApp: App {
    var body: some Scene {
        WindowGroup {
            GameView()
                .background(Color(red: 0.23, green: 0.15, blue: 0.09))
                .ignoresSafeArea(edges: .bottom)
        }
    }
}

// The whole game is the bundled index.html, shown in a web view.
struct GameView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        let web = WKWebView(frame: .zero, configuration: config)
        web.isOpaque = false
        web.backgroundColor = .clear
        web.scrollView.bounces = false
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            web.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return web
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
