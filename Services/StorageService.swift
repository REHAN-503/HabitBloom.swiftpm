//
//  StorageService.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import Foundation

/// Service for handling local data persistence using AppStorage
class StorageService: ObservableObject {
    
    // MARK: - Published Properties
    @Published var hasCompletedOnboarding: Bool = false
    @Published var userHabit: Habit?
    @Published var moodHistory: [Mood] = []
    @Published var streakData: Streak?
    @Published var lastAppOpenDate: Date?
    
    // MARK: - Private Properties
    private let userDefaults = UserDefaults.standard
    
    // MARK: - Initialization
    init() {
        loadAllData()
        checkDailyReset()
    }
    
    // MARK: - Data Loading
    private func loadAllData() {
        hasCompletedOnboarding = userDefaults.bool(forKey: Constants.StorageKeys.hasCompletedOnboarding)
        
        if let habitData = userDefaults.data(forKey: Constants.StorageKeys.userHabit),
           let habit = try? JSONDecoder().decode(Habit.self, from: habitData) {
            userHabit = habit
        }
        
        if let moodData = userDefaults.data(forKey: Constants.StorageKeys.moodHistory),
           let moods = try? JSONDecoder().decode([Mood].self, from: moodData) {
            moodHistory = moods
        }
        
        if let streakData = userDefaults.data(forKey: Constants.StorageKeys.streakData),
           let streak = try? JSONDecoder().decode(Streak.self, from: streakData) {
            self.streakData = streak
        }
        
        if let lastOpenDate = userDefaults.object(forKey: Constants.StorageKeys.lastAppOpenDate) as? Date {
            lastAppOpenDate = lastOpenDate
        }
    }
    
    // MARK: - Data Saving
    func saveHabit(_ habit: Habit) {
        userHabit = habit
        if let encoded = try? JSONEncoder().encode(habit) {
            userDefaults.set(encoded, forKey: Constants.StorageKeys.userHabit)
        }
    }
    
    func saveMood(_ mood: Mood) {
        // Remove existing mood for the same date if it exists
        moodHistory.removeAll { $0.date.isSameDay(as: mood.date) }
        moodHistory.append(mood)
        moodHistory.sort { $0.date > $1.date } // Sort by most recent first
        
        if let encoded = try? JSONEncoder().encode(moodHistory) {
            userDefaults.set(encoded, forKey: Constants.StorageKeys.moodHistory)
        }
    }
    
    func saveStreak(_ streak: Streak) {
        streakData = streak
        if let encoded = try? JSONEncoder().encode(streak) {
            userDefaults.set(encoded, forKey: Constants.StorageKeys.streakData)
        }
    }
    
    func setOnboardingCompleted(_ completed: Bool) {
        hasCompletedOnboarding = completed
        userDefaults.set(completed, forKey: Constants.StorageKeys.hasCompletedOnboarding)
    }
    
    // MARK: - Habit Management
    func completeHabit() {
        guard var habit = userHabit else { return }
        
        let today = Date()
        
        // Update habit completion
        habit.isCompletedToday = true
        habit.lastCompleted = today
        habit.completedDates.append(today)
        
        // Update streak
        updateStreakForCompletion()
        
        saveHabit(habit)
    }
    
    private func updateStreakForCompletion() {
        guard let habit = userHabit else { return }
        
        var streak: Streak
        let today = Date()
        
        if var existingStreak = streakData {
            // Check if we need to continue or restart the streak
            if existingStreak.canContinueToday {
                existingStreak.currentStreak += 1
                existingStreak.lastActiveDate = today
            } else {
                // Streak broken - restart with grace day logic
                existingStreak.currentStreak = 1
                existingStreak.lastActiveDate = today
            }
            
            // Update longest streak if needed
            if existingStreak.currentStreak > existingStreak.longestStreak {
                existingStreak.longestStreak = existingStreak.currentStreak
            }
            
            streak = existingStreak
        } else {
            // Create new streak
            streak = Streak(
                habitId: habit.id,
                currentStreak: 1,
                longestStreak: 1,
                startDate: today,
                lastActiveDate: today
            )
        }
        
        saveStreak(streak)
    }
    
    // MARK: - Daily Reset Logic
    private func checkDailyReset() {
        let today = Date()
        
        // If we haven't recorded today as the last open date, it's a new day
        if let lastOpen = lastAppOpenDate,
           !lastOpen.isSameDay(as: today) {
            // Reset daily completion flags
            resetDailyCompletion()
        }
        
        // Update last open date
        lastAppOpenDate = today
        userDefaults.set(today, forKey: Constants.StorageKeys.lastAppOpenDate)
    }
    
    private func resetDailyCompletion() {
        guard var habit = userHabit else { return }
        
        // Reset daily completion flag
        habit.isCompletedToday = false
        saveHabit(habit)
    }
    
    // MARK: - Data Clearing
    func clearAllData() {
        userDefaults.removeObject(forKey: Constants.StorageKeys.hasCompletedOnboarding)
        userDefaults.removeObject(forKey: Constants.StorageKeys.userHabit)
        userDefaults.removeObject(forKey: Constants.StorageKeys.moodHistory)
        userDefaults.removeObject(forKey: Constants.StorageKeys.streakData)
        userDefaults.removeObject(forKey: Constants.StorageKeys.lastAppOpenDate)
        
        hasCompletedOnboarding = false
        userHabit = nil
        moodHistory = []
        streakData = nil
        lastAppOpenDate = nil
    }
    
    // MARK: - Utility Methods
    func getTodaysMood() -> Mood? {
        moodHistory.first { $0.date.isToday() }
    }
    
    func getRecentMoodHistory(limit: Int = 7) -> [Mood] {
        moodHistory.prefix(limit).map { $0 }
    }
    
    func getMotivationalMessage() -> String {
        // This would load from the JSON file in a real implementation
        let messages = [
            "Every small step you take toward showing up for yourself matters deeply.",
            "Your worth isn't measured by perfect streaks. It's measured by your willingness to begin again.",
            "The fact that you're here right now, choosing growth over comfort, speaks to your inner strength.",
            "Progress isn't always linear, and that's perfectly okay. What matters is the direction of your heart."
        ]
        
        return messages.randomElement() ?? "You're doing great. Keep showing up for yourself."
    }
}