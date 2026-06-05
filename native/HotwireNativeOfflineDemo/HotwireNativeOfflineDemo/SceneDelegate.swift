import HotwireNative
import UIKit
import WebKit

let rootURL = URL(string: "https://startlingly-internal-amoeba.cloudpub.ru/demos")!

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    private let navigatorDelegate = DemoNavigatorDelegate()
    private lazy var tabBarController = HotwireTabBarController(navigatorDelegate: navigatorDelegate)
    private lazy var airplaneMonitor = AirplaneModeMonitor { [weak self] airplaneOn in
        self?.updateTabIcon(airplaneOn: airplaneOn)
    }

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }

        window = UIWindow(windowScene: windowScene)
        window?.rootViewController = tabBarController
        window?.makeKeyAndVisible()

        tabBarController.load(HotwireTab.all)
        airplaneMonitor.start()
    }

    private func updateTabIcon(airplaneOn: Bool) {
        guard let firstVC = tabBarController.viewControllers?.first else { return }
        firstVC.tabBarItem.image = UIImage(systemName: airplaneOn ? "airplane" : "wifi")
        firstVC.tabBarItem.title = airplaneOn ? "Офлайн" : "Онлайн"
        tabBarController.tabBar.setNeedsLayout()
        tabBarController.tabBar.layoutIfNeeded()
    }
}
