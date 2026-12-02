import SwiftUI
import WebKit

@main
struct BaghChalApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct GameWebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.scrollView.isScrollEnabled = false
        webView.isOpaque = false
        webView.backgroundColor = UIColor(red: 248/255.0, green: 249/255.0, blue: 250/255.0, alpha: 1.0)

        let fileManager = FileManager.default
        let mainBundleUrl = Bundle.main.bundleURL
        let directUrl = mainBundleUrl.appendingPathComponent("bagh_chal_bilingual.html")

        if let htmlPath = Bundle.main.path(forResource: "bagh_chal_bilingual", ofType: "html"),
           let htmlData = try? Data(contentsOf: URL(fileURLWithPath: htmlPath)),
           let htmlString = String(data: htmlData, encoding: .utf8) {
            webView.loadHTMLString(htmlString, baseURL: mainBundleUrl)
        } else if fileManager.fileExists(atPath: directUrl.path),
                  let htmlData = try? Data(contentsOf: directUrl),
                  let htmlString = String(data: htmlData, encoding: .utf8) {
            webView.loadHTMLString(htmlString, baseURL: mainBundleUrl)
        } else if let htmlPath = Bundle.main.path(forResource: "bagh_chal_bilingual", ofType: "html") {
            let url = URL(fileURLWithPath: htmlPath)
            webView.loadFileURL(url, allowingReadAccessTo: mainBundleUrl)
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}

struct ContentView: View {
    var body: some View {
        GameWebView()
            .ignoresSafeArea()
    }
}
