import Combine
import SwiftUI

struct SingaporeTimeMenuBarLabel: View {
    @StateObject private var clock = MinuteClock()

    var body: some View {
        Image(systemName: "folder.badge.gearshape")
            .accessibilityLabel(AppConstants.appName)
        Text(verbatim: "sg " + RegionalTime.singaporeClock.string(from: clock.date))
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
