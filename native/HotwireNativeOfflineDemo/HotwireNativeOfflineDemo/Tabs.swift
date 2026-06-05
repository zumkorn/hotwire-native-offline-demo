import Foundation
import UIKit
import HotwireNative

extension HotwireTab {
    static let all: [HotwireTab] = [.demo, .offline]

    static let demo = HotwireTab(
        title: "Демо",
        image: UIImage(systemName: "wifi.slash")!,
        url: rootURL
    )

    // Демо офлайн-фолбэка: SW гонит запрос против networkTimeout и при плохой
    // сети подменяет страницу на /offline. Включи авиа-режим и открой вкладку.
    static let offline = HotwireTab(
        title: "Плохой интернет",
        image: UIImage(systemName: "wifi.exclamationmark")!,
        url: rootURL.appendingPathComponent("offline_fallback")
    )
}
