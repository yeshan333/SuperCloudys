import SwiftUI
import WidgetKit

struct ChinaTimeEntry: TimelineEntry {
    let date: Date
}

struct ChinaTimeProvider: TimelineProvider {
    func placeholder(in context: Context) -> ChinaTimeEntry {
        ChinaTimeEntry(date: .now)
    }

    func getSnapshot(in context: Context, completion: @escaping (ChinaTimeEntry) -> Void) {
        completion(ChinaTimeEntry(date: .now))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<ChinaTimeEntry>) -> Void) {
        let now = Date.now
        let minute = Calendar(identifier: .gregorian).dateInterval(of: .minute, for: now)!.start
        // 预留一小时的条目，在系统延迟重新加载时继续走时。
        let entries = (0..<120).map { offset in
            ChinaTimeEntry(date: minute.addingTimeInterval(TimeInterval(offset * 60)))
        }
        completion(Timeline(entries: entries, policy: .after(minute.addingTimeInterval(3600))))
    }
}

@main
struct ChinaTimeWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "ChinaTimeWidget", provider: ChinaTimeProvider()) { entry in
            VStack(alignment: .leading, spacing: 4) {
                Label("北京时间", systemImage: "clock")
                    .font(.subheadline)
                Spacer()
                Text(verbatim: RegionalTime.beijingClock.string(from: entry.date))
                    .font(.system(size: 38, weight: .medium, design: .rounded))
                    .monospacedDigit()
                    .minimumScaleFactor(0.7)
                Text(verbatim: RegionalTime.beijingDay.string(from: entry.date))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .lineLimit(1)
            .frame(maxWidth: .infinity, alignment: .leading)
            .containerBackground(.background, for: .widget)
        }
        .configurationDisplayName("北京时间")
        .description("查看中国标准时间（UTC+8）和日期。")
        .supportedFamilies([.systemSmall])
    }
}
