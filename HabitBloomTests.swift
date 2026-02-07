//
//  HabitBloomTests.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import Foundation
import XCTest

// Simple tests to verify core functionality
class HabitBloomTests: XCTestCase {
    
    func testHabitCreation() {
        let habit = Habit(name: "Test Habit", why: "Testing purposes")
        XCTAssertEqual(habit.name, "Test Habit")
        XCTAssertEqual(habit.why, "Testing purposes")
        XCTAssertEqual(habit.streak, 0)
        XCTAssertFalse(habit.isCompletedToday)
    }
    
    func testMoodTypes() {
        XCTAssertEqual(MoodType.allCases.count, 5)
        XCTAssertTrue(MoodType.allCases.contains(.good))
        XCTAssertTrue(MoodType.allCases.contains(.amazing))
    }
    
    func testStreakEncouragement() {
        let streak = Streak(habitId: "test", currentStreak: 5, longestStreak: 10)
        XCTAssertTrue(streak.encouragementMessage.contains("building"))
    }
    
    func testDateExtensions() {
        let today = Date()
        XCTAssertTrue(today.isToday())
        XCTAssertFalse(today.isYesterday())
        
        let yesterday = Calendar.current.date(byAdding: .day, value: -1, to: today)!
        XCTAssertTrue(yesterday.isYesterday())
    }
}