import LumiUI
import SwiftUI

/// Eye care reminder control buttons.
///
/// 与 Stretch / Hydration 提醒插件保持一致：复用共享 `AppButton`，
/// 未启动为 `primary` 实心按钮，运行中切换为 `destructive` 停止按钮。
struct EyeCareReminderControls: View {
    @State private var manager = EyeCareReminderManager.shared

    // 显式声明翻译key以防止Xcode构建时删除
    private static let startButtonTitle = String(localized: "Start", table: "EyeCareReminder", bundle: .module)
    private static let stopButtonTitle = String(localized: "Stop", table: "EyeCareReminder", bundle: .module)

    var body: some View {
        HStack(spacing: 8) {
            AppButton(
                manager.isActive ? Self.stopButtonTitle : Self.startButtonTitle,
                systemImage: manager.isActive ? "stop.fill" : "play.fill",
                style: manager.isActive ? .destructive : .primary,
                size: .small
            ) {
                if manager.isActive {
                    manager.stop()
                } else {
                    manager.start()
                }
            }
        }
    }
}
