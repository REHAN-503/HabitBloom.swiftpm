//
//  Date+Extensions.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import Foundation

extension Date {
    
    /// Check if this date is today
    func isToday() -> Bool {
        Calendar.current.isDateInToday(self)
    }
    
    /// Check if this date is yesterday
    func isYesterday() -> Bool {
        Calendar.current.isDateInYesterday(self)
    }
    
    /// Check if this date is tomorrow
    func isTomorrow() -> Bool {
        Calendar.current.isDateInTomorrow(self)
    }
    
    /// Get the start of the day for this date
    var startOfDay: Date {
        Calendar.current.startOfDay(for: self)
    }
    
    /// Get the end of the day for this date
    var endOfDay: Date {
        Calendar.current.date(bySettingHour: 23, minute: 59, second: 59, of: self.startOfDay)!
    }
    
    /// Get formatted date string (e.g., "Jan 15, 2024")
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: self)
    }
    
    /// Get formatted time string (e.g., "3:30 PM")
    var formattedTime: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .none
        formatter.timeStyle = .short
        return formatter.string(from: self)
    }
    
    /// Get day of week name (e.g., "Monday")
    var dayOfWeek: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        return formatter.string(from: self)
    }
    
    /// Get abbreviated day of week (e.g., "Mon")
    var shortDayOfWeek: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "E"
        return formatter.string(from: self)
    }
    
    /// Get relative date string (Today, Yesterday, Tomorrow, or formatted date)
    var relativeDateString: String {
        if self.isToday() {
            return "Today"
        } else if self.isYesterday() {
            return "Yesterday"
        } else if self.isTomorrow() {
            return "Tomorrow"
        } else {
            return self.formattedDate
        }
    }
    
    /// Get the number of days between this date and another date
    func days(from date: Date) -> Int {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day], from: date, to: self)
        return components.day ?? 0
    }
    
    /// Check if two dates are on the same day
    func isSameDay(as date: Date) -> Bool {
        Calendar.current.isDate(self, inSameDayAs: date)
    }
    
    /// Add days to this date
    func adding(days: Int) -> Date {
        Calendar.current.date(byAdding: .day, value: days, to: self)!
    }
    
    /// Get array of dates for the past week
    static func pastWeek() -> [Date] {
        let calendar = Calendar.current
        return (0...6).map { daysAgo in
            calendar.date(byAdding: .day, value: -daysAgo, to: Date())!
        }
    }
    
    /// Check if date is within the current week
    func isThisWeek() -> Bool {
        let calendar = Calendar.current
        let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: Date()))!
        let endOfWeek = calendar.date(byAdding: .day, value: 7, to: startOfWeek)!
        return (startOfWeek...endOfWeek).contains(self)
    }
    
    /// Get the date for the beginning of this week (Sunday)
    var startOfWeek: Date {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: self)
        return calendar.date(from: components)!
    }
    
    /// Get the date for the end of this week (Saturday)
    var endOfWeek: Date {
        let calendar = Calendar.current
        return calendar.date(byAdding: .day, value: 6, to: self.startOfWeek)!
    }
}

// MARK: - Convenience Initializers
extension Date {
    /// Create a date from year, month, and day components
    init(year: Int, month: Int, day: Int, hour: Int = 0, minute: Int = 0, second: Int = 0) {
        var components = DateComponents()
        components.year = year
        components.month = month
        components.day = day
        components.hour = hour
        components.minute = minute
        components.second = second
        
        self = Calendar.current.date(from: components)!
    }
}