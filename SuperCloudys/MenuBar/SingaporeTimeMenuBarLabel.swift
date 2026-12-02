import Combine
import SwiftUI

struct SingaporeTimeMenuBarLabel: View {
    @StateObject private var clock = MinuteClock()

    var body: some View {
        let day = RegionalTime.singaporeDay.string(from: clock.date)
        let time = RegionalTime.singaporeClock.string(from: clock.date)
        let label = Text(verbatim: "\(AppConstants.appName)，新加坡日期和时间 \(day) \(time)")

        // 菜单栏标题按单行排版，用一张模板图保留双行布局并跟随系统着色。
        Image(size: CGSize(width: 66, height: 22), label: label) { context in
            context.draw(Image(systemName: "folder.badge.gearshape"),
                         in: CGRect(x: 0, y: 3, width: 20, height: 16))
            context.draw(Text(verbatim: day).font(.system(size: 9.5, weight: .medium).monospacedDigit()),
                         at: CGPoint(x: 44, y: 5))
            context.draw(Text(verbatim: "sg " + time).font(.system(size: 10.5, weight: .semibold).monospacedDigit()),
                         at: CGPoint(x: 44, y: 16))
        }
        .renderingMode(.template)
    }
}

@MainActor
private final class MinuteClock: ObservableObject {
    @Published private(set) var date = Date()
    private var timerCancellation: AnyCancellable?

    init() {
        let nextMinute = Calendar.current.dateInterval(of: .minute, for: date)!.end
        let timer = Timer(fire: nextMinute, interval: 60, repeats: true) { [weak self] _ in
            MainActor.assumeIsolated { self?.date = .now }
        }
        RunLoop.main.add(timer, forMode: .common)
        timerCancellation = AnyCancellable { timer.invalidate() }
    }
}
