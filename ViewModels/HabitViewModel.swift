//
//  HabitViewModel.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import Foundation
import SwiftUI
import Combine

/// ViewModel for managing habit-related state and business logic
@MainActor
class HabitViewModel: ObservableObject {
    
    // MARK: - Published Properties
    @Published var storageService = StorageService()
    @Published var notificationService = NotificationService()
    
    @Published var currentHabit: Habit?
    @Published var currentStreak: Streak?
    @Published var todaysMood: Mood?
    @Published var isOnboardingComplete: Bool = false
    @Published var showCompletionView: Bool = false
    @Published var showMoodPicker: Bool = false
    @Published var isLoading: Bool = false
    
    // MARK: - Computed Properties
    var hasHabit: Bool {
        currentHabit != nil
    }
    
    var canCompleteHabit: Bool {
        guard let habit = currentHabit else { return false }
        return habit.canCompleteToday
    }
    
    var todaysMotivationalMessage: String {
        storageService.getMotivationalMessage()
    }
    
    var streakMessage: String {
        guard let streak = currentStreak else { return "Start your journey today!" }
        return streak.encouragementMessage
    }
    
    var streakBrokenMessage: String {
        guard let streak = currentStreak else { return "" }
        return streak.brokenStreakMessage
    }
    
    // MARK: - Initialization
    init() {
        setupBindings()
        loadInitialData()
    }
    
    // MARK: - Setup
    private func setupBindings() {
        // Bind storage service properties to view model
        $storageService
            .compactMap(\.userHabit)
            .assign(to: &$currentHabit)
        
        $storageService
            .compactMap(\.streakData)
            .assign(to: &$currentStreak)
        
        $storageService
            .map(\.hasCompletedOnboarding)
            .assign(to: &$isOnboardingComplete)
        
        // Load today's mood when mood history changes
        $storageService
            .map { storage in storage.getTodaysMood() }
            .assign(to: &$todaysMood)
    }
    
    private func loadInitialData() {
        isLoading = true
        
        // Load data asynchronously to avoid blocking UI
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            self?.isLoading = false
        }
    }
    
    // MARK: - Habit Management
    func createHabit(name: String, why: String) {
        let newHabit = Habit(name: name, why: why)
        storageService.saveHabit(newHabit)
        
        // Create initial streak
        let streak = Streak(habitId: newHabit.id)
        storageService.saveStreak(streak)
        
        // Setup notifications
        notificationService.setupDefaultNotifications()
        
        // Mark onboarding as complete
        completeOnboarding()
    }
    
    func completeOnboarding() {
        storageService.setOnboardingCompleted(true)
    }
    
    func completeHabit() {
        guard canCompleteHabit else { return }
        
        // Show completion flow
        showCompletionView = true
        
        // Complete the habit in storage
        storageService.completeHabit()
        
        // Send completion notification
        notificationService.sendCompletionNotification()
        
        // Check for streak milestones
        if let streak = currentStreak, 
           [7, 14, 30, 60, 90, 180, 365].contains(streak.currentStreak) {
            notificationService.sendStreakEncouragementNotification(streakDays: streak.currentStreak)
        }
    }
    
    func completeHabitWithMood(_ mood: MoodType, note: String? = nil) {
        // Save mood
        let moodEntry = Mood(mood: mood, note: note)
        storageService.saveMood(moodEntry)
        
        // Complete the habit
        completeHabit()
        
        // Hide completion view
        showCompletionView = false
    }
    
    // MARK: - Mood Management
    func saveMood(_ mood: MoodType, note: String? = nil) {
        let moodEntry = Mood(mood: mood, note: note)
        storageService.saveMood(moodEntry)
    }
    
    func getMoodHistory(limit: Int = 14) -> [Mood] {
        storageService.getRecentMoodHistory(limit: limit)
    }
    
    // MARK: - Streak Management
    func getCurrentStreak() -> Streak? {
        currentStreak
    }
    
    func getLongestStreak() -> Int {
        currentStreak?.longestStreak ?? 0
    }
    
    // MARK: - Navigation
    func dismissCompletionView() {
        showCompletionView = false
    }
    
    func showMoodSelection() {
        showMoodPicker = true
    }
    
    func dismissMoodPicker() {
        showMoodPicker = false
    }
    
    // MARK: - Reset and Debug
    func resetApp() {
        storageService.clearAllData()
        notificationService.cancelAllNotifications()
        currentHabit = nil
        currentStreak = nil
        todaysMood = nil
        isOnboardingComplete = false
    }
    
    func loadSampleData() {
        // Create sample habit
        let sampleHabit = Habit.sample
        storageService.saveHabit(sampleHabit)
        
        // Create sample streak
        let sampleStreak = Streak.sample
        storageService.saveStreak(sampleStreak)
        
        // Add sample mood history
        Mood.sampleHistory.forEach { mood in
            storageService.saveMood(mood)
        }
        
        storageService.setOnboardingCompleted(true)
    }
    
    // MARK: - Utility Methods
    func getCompletionMessages() -> [String] {
        [
            "Beautiful work! You've honored your commitment to yourself today.",
            "Wonderful! Taking this moment for yourself makes such a difference.",
            "You did it! Every day you choose yourself is a victory worth celebrating.",
            "Gentle and consistent—that's the way forward. Well done today!",
            "Your dedication to showing up for yourself is truly inspiring."
        ]
    }
    
    func getRandomCompletionMessage() -> String {
        getCompletionMessages().randomElement() ?? Constants.Messages.completionSuccess
    }
}
