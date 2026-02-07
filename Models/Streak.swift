//
//  Streak.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import Foundation

/// Represents a habit streak with detailed tracking information
struct Streak: Identifiable, Codable, Equatable {
    let id: String
    let habitId: String
    var currentStreak: Int
    var longestStreak: Int
    var startDate: Date
    var lastActiveDate: Date?
    var isActive: Bool
    
    init(
        id: String = UUID().uuidString,
        habitId: String,
        currentStreak: Int = 0,
        longestStreak: Int = 0,
        startDate: Date = Date(),
        lastActiveDate: Date? = nil,
        isActive: Bool = true
    ) {
        self.id = id
        self.habitId = habitId
        self.currentStreak = currentStreak
        self.longestStreak = longestStreak
        self.startDate = startDate
        self.lastActiveDate = lastActiveDate
        self.isActive = isActive
    }
    
    /// Check if the streak was maintained yesterday
    var wasActiveYesterday: Bool {
        guard let lastActive = lastActiveDate else { return false }
        return Calendar.current.isDateInYesterday(lastActive)
    }
    
    /// Check if the streak can be continued today
    var canContinueToday: Bool {
        lastActiveDate == nil || 
        Calendar.current.isDateInYesterday(lastActiveDate!) ||
        Calendar.current.isDate(Date(), inSameDayAs: lastActiveDate!)
    }
    
    /// Get encouraging message based on streak length
    var encouragementMessage: String {
        switch currentStreak {
        case 0:
            return "Every journey begins with a single step. You've got this!"
        case 1...3:
            return "Great start! Building consistency takes time and kindness."
        case 4...7:
            return "You're developing a wonderful routine. Keep showing up for yourself!"
        case 8...14:
            return "Two weeks of dedication! Your commitment is inspiring."
        case 15...30:
            return "A month of consistent self-care. You're creating positive change!"
        case 31...60:
            return "Two months of showing up for yourself. This is truly impressive!"
        case 61...90:
            return "Three months of dedication! You're building lasting positive habits."
        case 91...180:
            return "Half a year of consistency! Your commitment to growth is remarkable."
        case 181...365:
            return "A full year of showing up for yourself! This is extraordinary dedication."
        default:
            return "Your incredible consistency over \(currentStreak) days shows the power of small, daily actions. You're amazing!"
        }
    }
    
    /// Get gentle message when streak is broken
    var brokenStreakMessage: String {
        "It's okay to have off days. What matters is that you're here now, ready to begin again. Your worth isn't defined by perfect streaks."
    }
    
    /// Get streak formatted for display
    var formattedStreak: String {
        "\(currentStreak) day\(currentStreak == 1 ? "" : "s")"
    }
    
    /// Get longest streak formatted for display
    var formattedLongestStreak: String {
        "\(longestStreak) day\(longestStreak == 1 ? "" : "s")"
    }
}

extension Streak {
    /// Create a sample streak for preview/testing
    static var sample: Streak {
        Streak(
            habitId: "sample-habit",
            currentStreak: 12,
            longestStreak: 15,
            startDate: Calendar.current.date(byAdding: .day, value: -30, to: Date())!,
            lastActiveDate: Calendar.current.date(byAdding: .day, value: -1, to: Date())!
        )
    }
}