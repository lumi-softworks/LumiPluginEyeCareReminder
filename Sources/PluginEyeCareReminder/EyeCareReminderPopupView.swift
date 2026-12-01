import SwiftUI

/// Status bar popup view for the Eye Care Reminder plugin
public struct EyeCareReminderPopupView: View {
    @State private var manager = EyeCareReminderManager.shared

    let configuration: EyeCareReminderConfiguration

    public init(configuration: EyeCareReminderConfiguration) {
        self.configuration = configuration
    }

    public var body: some View {
        VStack(spacing: 0) {
            // Header、间隔选择器与开始按钮同一行：左侧插件名，右侧常用 chip、
            // overflow 下拉与开始按钮；不再单列「间隔」小标题。
            HStack(spacing: 4) {
                Image(systemName: "eye.fill")
                    .font(.system(size: 11))
                    .foregroundColor(.green)

                Text("Eye Care", tableName: "EyeCareReminder", bundle: .module)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.primary)

                Spacer()

                EyeCareIntervalPicker(configuration: configuration)

                EyeCareReminderControls()
            }
            .padding(.horizontal, 12)
            .padding(.top, 8)
            .padding(.bottom, 4)

            // Status info
            VStack(alignment: .leading, spacing: 4) {
                Text("Status", tableName: "EyeCareReminder", bundle: .module)
                    .font(.system(size: 9))
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 12)
                    .padding(.top, 4)

                EyeCareReminderStatusInfo()
            }
        }
        .padding(.bottom, 8)
        .background(
            ZStack {
                LinearGradient(
                    colors: [
                        Color.green.opacity(0.05),
                        Color.blue.opacity(0.03),
                        Color.clear
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                ZStack {
                    Image(systemName: "eye.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.green.opacity(0.04))
                        .rotationEffect(.degrees(-15))
                        .offset(x: 100, y: 40)
                }
            }
        )
        .clipped()
    }
}
