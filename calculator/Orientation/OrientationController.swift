import UIKit
import Observation


@MainActor
@Observable
final class OrientationController {
    static let shared = OrientationController()

    private(set) var supportedOrientations: UIInterfaceOrientationMask = .allButUpsideDown

    var isLocked: Bool { supportedOrientations != .allButUpsideDown }

    func rotate() {
        guard let scene = activeScene else { return }
        let isPortrait = scene.effectiveGeometry.interfaceOrientation.isPortrait
        apply(isPortrait ? .landscapeRight : .portrait, in: scene)
    }

    func unlock() {
        guard let scene = activeScene else { return }
        apply(.allButUpsideDown, in: scene)
    }

    private func apply(_ mask: UIInterfaceOrientationMask, in scene: UIWindowScene) {
        supportedOrientations = mask
        scene.keyWindow?.rootViewController?.setNeedsUpdateOfSupportedInterfaceOrientations()
        scene.requestGeometryUpdate(.iOS(interfaceOrientations: mask)) { error in
            // split view
            print("Rotation request failed: \(error.localizedDescription)")
        }
    }

    private var activeScene: UIWindowScene? {
        let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
        return scenes.first { $0.activationState == .foregroundActive } ?? scenes.first
    }
}
