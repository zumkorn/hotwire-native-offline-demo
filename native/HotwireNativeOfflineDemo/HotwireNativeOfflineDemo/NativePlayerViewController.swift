import AVKit
import UIKit

/// Нативный экран плеера, открываемый из веба через NavigatorDelegate.
/// Subclass AVPlayerViewController — системный плеер с контролами, поверх
/// которого можно добавить свой UI (заголовок, бейдж источника и т.п.).
///
/// Видео стримится из сети, поэтому офлайн здесь не работает: AVPlayer
/// загружает медиа мимо WKWebView и его Service Worker.
final class NativePlayerViewController: AVPlayerViewController {
    private let videoURL: URL

    init(videoURL: URL) {
        self.videoURL = videoURL
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("Use init(videoURL:) instead.")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Нативный плеер"
        player = AVPlayer(url: videoURL)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        player?.play()
    }
}
