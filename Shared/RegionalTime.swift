import Foundation

enum RegionalTime {
    private static func formatter(_ format: String, locale: String, zone: String) -> DateFormatter {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: locale)
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.timeZone = TimeZone(identifier: zone)!
        formatter.dateFormat = format
        return formatter
    }

    static let singaporeDay = formatter("MM-dd", locale: "en_US_POSIX", zone: "Asia/Singapore")
    static let singaporeClock = formatter("HH:mm", locale: "en_US_POSIX", zone: "Asia/Singapore")
    static let beijingClock = formatter("HH:mm", locale: "en_US_POSIX", zone: "Asia/Shanghai")
    static let beijingDay = formatter("M月d日 EEEE", locale: "zh_CN", zone: "Asia/Shanghai")
}
