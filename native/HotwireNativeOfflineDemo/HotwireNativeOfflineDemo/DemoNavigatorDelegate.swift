import HotwireNative
import UIKit

/// Перехватывает навигацию на пути, помеченные в path-configuration как
/// `view-controller: "native-player"`, и показывает нативный экран плеера
/// вместо web-вью. Демонстрирует мост web → native: ссылка на сервере,
/// экран — нативный Swift-контроллер.
final class DemoNavigatorDelegate: NavigatorDelegate {
    func handle(proposal: VisitProposal, from navigator: Navigator) -> ProposalResult {
        guard proposal.properties["view-controller"] as? String == "native-player" else {
            return .accept
        }

        let controller = NativePlayerViewController(videoURL: videoURL(for: proposal))
        return .acceptCustom(controller)
    }

    /// URL видео берём из query `?src=...`, резолвим относительно URL предложения —
    /// чтобы работало и на localhost, и на проде. Фолбэк — /media/video.mp4.
    private func videoURL(for proposal: VisitProposal) -> URL {
        let components = URLComponents(url: proposal.url, resolvingAgainstBaseURL: false)
        let src = components?.queryItems?.first { $0.name == "src" }?.value ?? "/media/video.mp4"
        return URL(string: src, relativeTo: proposal.url)?.absoluteURL ?? proposal.url
    }
}
