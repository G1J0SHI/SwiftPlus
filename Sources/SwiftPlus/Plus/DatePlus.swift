import Foundation

/// Date convenience extensions.
public extension Date {
    /// Returns `true` when this date falls on the current calendar day.
    var isToday: Bool {
        Calendar.current.isDateInToday(self)
    }

    /// Returns `true` when this date falls on yesterday.
    var isYesterday: Bool {
        Calendar.current.isDateInYesterday(self)
    }

    /// Returns `true` when this date falls on tomorrow.
    var isTomorrow: Bool {
        Calendar.current.isDateInTomorrow(self)
    }

    /// Returns `true` when this date is on a weekend in the current calendar.
    var isWeekend: Bool {
        Calendar.current.isDateInWeekend(self)
    }

    /// Returns `true` when this date is strictly earlier than now.
    var isInPast: Bool {
        self < Date()
    }

    /// Returns `true` when this date is strictly later than now.
    var isInFuture: Bool {
        self > Date()
    }

    /// Start of the calendar day (`00:00:00`) for this date.
    var startOfDay: Date {
        Calendar.current.startOfDay(for: self)
    }

    /// Last second of the calendar day (`23:59:59`) for this date.
    var endOfDay: Date {
        let components = DateComponents(day: 1, second: -1)
        return Calendar.current.date(byAdding: components, to: startOfDay) ?? self
    }

    /// Returns a new date offset by the given number of days, hours, and minutes.
    func adding(days: Int = 0, hours: Int = 0, minutes: Int = 0) -> Date {
        let components = DateComponents(day: days, hour: hours, minute: minutes)
        return Calendar.current.date(byAdding: components, to: self) ?? self
    }

    /// ISO-8601 string representation in UTC (for example, `"2026-12-20T14:00:00Z"`).
    var iso8601String: String {
        formatted(.iso8601)
    }
}
