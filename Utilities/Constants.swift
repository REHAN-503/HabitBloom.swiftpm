//
//  Constants.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import Foundation
import SwiftUI

/// Centralized constants for the HabitBloom app
enum Constants {
    
    // MARK: - Storage Keys
    enum StorageKeys {
        static let hasCompletedOnboarding = "hasCompletedOnboarding"
        static let userHabit = "userHabit"
        static let moodHistory = "moodHistory"
        static let streakData = "streakData"
        static let lastAppOpenDate = "lastAppOpenDate"
        static let dailyReflections = "dailyReflections"
    }
    
    // MARK: - Animation Values
    enum Animations {
        static let defaultDuration = 0.3
        static let longDuration = 0.5
        static let bounceDuration = 0.4
        static let fadeDuration = 0.2
        static let springResponse = 0.6
        static let springDamping = 0.8
    }
    
    // MARK: - Timing Constants
    enum Timing {
        static let dailyResetHour = 0  // Midnight
        static let notificationHour = 19  // 7 PM reminder
        static let animationDebounce = 0.1
    }
    
    // MARK: - UI Dimensions
    enum Dimensions {
        static let cornerRadiusSmall = 8.0
        static let cornerRadiusMedium = 12.0
        static let cornerRadiusLarge = 16.0
        static let paddingSmall = 8.0
        static let paddingMedium = 16.0
        static let paddingLarge = 24.0
        static let buttonHeight = 50.0
        static let onboardingIndicatorSize = 8.0
        static let onboardingIndicatorSpacing = 8.0
    }
    
    // MARK: - App-Specific Colors
    enum Colors {
        /// Soft, calming color palette
        static let primaryGreen = Color(hex: "4F772D")
        static let softGreen = Color(hex: "90A955")
        static let lightGreen = Color(hex: "ECF39E")
        static let softYellow = Color(hex: "FEF9E7")
        static let warmOrange = Color(hex: "E8AE5B")
        static let softPink = Color(hex: "FFD1DC")
        static let calmBlue = Color(hex: "C8E2FB")
        
        /// Accent and feedback colors
        static let success = Color(hex: "38B000")
        static let encouragement = Color(hex: "FF9E00")
        static let gentleWarning = Color(hex: "FF6B35")
        static let softBackground = Color(hex: "FAFAFA")
        
        // MARK: - Glassy Palette
        static let softBlue = Color(hex: "A3C4F3")
        static let softMint = Color(hex: "90BE6D")
        static let softLavender = Color(hex: "CDB4DB")
        
        static let glassyGradient = LinearGradient(
            colors: [softBlue, softMint, softLavender],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    // MARK: - Haptic Feedback
    enum Haptics {
        static let light = "light"
        static let medium = "medium"
        static let heavy = "heavy"
        static let success = "success"
        static let error = "error"
    }
    
    // MARK: - Messages
    enum Messages {
        static let welcomeTitle = "Welcome to HabitBloom"
        static let welcomeMessage = "A gentle space to build meaningful habits, one day at a time."
        
        static let habitPurposeTitle = "Why Habits Matter"
        static let habitPurposeMessage = "Habits help us show up for ourselves consistently, creating space for growth and self-care in our busy lives."
        
        static let completionSuccess = "Wonderful! You've shown up for yourself today."
        static let streakEncouragement = "Every day you choose yourself matters."
        static let streakBroken = "It's okay to have off days. What matters is that you're here now."
        
        static let dailyReminder = "Time for your daily habit check-in"
        static let morningReminder = "Start your day with intention"
    }
}

// MARK: - Color Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (r, g, b, a) = ((int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17, 255)
        case 6: // RGB (24-bit)
            (r, g, b, a) = (int >> 16, int >> 8 & 0xFF, int & 0xFF, 255)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (r, g, b, a) = (0, 0, 0, 255)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}