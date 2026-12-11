import SwiftUI

/// the rotate button 
struct TopBar: View {
    @Environment(OrientationController.self) private var orientation
    @Environment(\.theme) private var theme

    var body: some View {
        HStack(spacing: 10) {
            Spacer()
            if orientation.isLocked {
                iconButton("lock.rotation", id: "button.unlockRotation", label: "Unlock rotation") {
                    orientation.unlock()
                }
            }
            iconButton("rotate.right", id: "button.rotate", label: "Rotate screen") {
                orientation.rotate()
            }
        }
    }

    private func iconButton(_ symbol: String, id: String, label: String,
                            action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(theme.functionKey.foreground)
                .frame(width: 40, height: 40)
                .background(theme.functionKey.background, in: Circle())
        }
        .buttonStyle(PressScaleButtonStyle())
        .accessibilityIdentifier(id)
        .accessibilityLabel(label)
    }
}
