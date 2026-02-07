//
//  Habit.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import Foundation

/// Represents a user's habit with tracking information
struct Habit: Identifiable, Codable, Equatable {
    let id: String
    var name: String
    var why: String  // The meaningful reason behind the habit
    var createdAt: Date
    var lastCompleted: Date?
    var streak: Int
    var completedDates: [Date]
    var isCompletedToday: Bool
    
    init(
        id: String = UUID().uuidString,
        name: String,
        why: String,
        createdAt: Date = Date(),
        lastCompleted: Date? = nil,
        streak: Int = 0,
        completedDates: [Date] = [],
        isCompletedToday: Bool = false
    ) {
        self.id = id
        self.name = name
        self.why = why
        self.createdAt = createdAt
        self.lastCompleted = lastCompleted
        self.streak = streak
        self.completedDates = completedDates
        self.isCompletedToday = isCompletedToday
    }
    
    /// Check if the habit was completed yesterday (for streak calculation)
    var wasCompletedYesterday: Bool {
        guard let lastCompleted = lastCompleted else { return false }
        return Calendar.current.isDateInYesterday(lastCompleted)
    }
    
    /// Check if the habit can be completed today
    var canCompleteToday: Bool {
        !isCompletedToday
    }
    
    /// Get the formatted creation date
    var formattedCreationDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: createdAt)
    }
}

extension Habit {
    /// Create a sample habit for preview/testing
    static var sample: Habit {
        Habit(
            name: "Morning Meditation",
            why: "To start each day with calm and clarity",
            streak: 7,
            completedDates: [
                Calendar.current.date(byAdding: .day, value: -1, to: Date())!,
                Calendar.current.date(byAdding: .day, value: -2, to: Date())!,
                Calendar.current.date(byAdding: .day, value: -3, to: Date())!
            ],
            isCompletedToday: false
        )
    }
}