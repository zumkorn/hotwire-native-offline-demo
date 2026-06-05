import HotwireNative
import UIKit
import WebKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        enableServiceWorkerSupport()
        loadPathConfiguration()
        return true
    }

    // Service Worker / Cache Storage в WKWebView включаются только если:
    // 1) В Info.plist прописан WKAppBoundDomains
    // 2) На WKWebViewConfiguration выставлен limitsNavigationsToAppBoundDomains = true
    private func enableServiceWorkerSupport() {
        Hotwire.config.makeCustomWebView = { config in
            config.limitsNavigationsToAppBoundDomains = true
            let webView = WKWebView(frame: .zero, configuration: config)
            webView.isInspectable = true
            return webView
        }
    }

    private func loadPathConfiguration() {
        let url = Bundle.main.url(forResource: "path-configuration", withExtension: "json")!
        Hotwire.loadPathConfiguration(from: [.file(url)])
    }

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
    }
}
