//
//  Mood.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import Foundation

/// Represents a user's mood entry
struct Mood: Identifiable, Codable, Equatable {
    let id: String
    let date: Date
    let mood: MoodType
    let note: String?
    
    init(
        id: String = UUID().uuidString,
        date: Date = Date(),
        mood: MoodType,
        note: String? = nil
    ) {
        self.id = id
        self.date = date
        self.mood = mood
        self.note = note
    }
    
    /// Get the formatted date for display
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: date)
    }
}

/// Different mood types with associated colors and emojis
enum MoodType: String, CaseIterable, Codable {
    case amazing = "Amazing"
    case good = "Good"
    case okay = "Okay"
    case struggling = "Struggling"
    case difficult = "Difficult"
    
    /// Get emoji representation for each mood
    var emoji: String {
        switch self {
        case .amazing: return "🌟"
        case .good: return "😊"
        case .okay: return "😌"
        case .struggling: return "💭"
        case .difficult: return "💙"
        }
    }
    
    /// Get descriptive text for each mood
    var description: String {
        switch self {
        case .amazing: return "Feeling wonderful and energized"
        case .good: return "Having a positive day"
        case .okay: return "Managing okay today"
        case .struggling: return "Finding things a bit challenging"
        case .difficult: return "Having a tough time right now"
        }
    }
    
    /// Get gentle color representation (soft pastels)
    var color: String {
        switch self {
        case .amazing: return "FFD700"  // Gold
        case .good: return "90EE90"     // Light green
        case .okay: return "87CEEB"     // Sky blue
        case .struggling: return "FFB6C1" // Light pink
        case .difficult: return "DDA0DD"  // Plum
        }
    }
}

extension Mood {
    /// Create a sample mood for preview/testing
    static var sample: Mood {
        Mood(
            date: Date(),
            mood: .good,
            note: "Feeling grateful for small moments today"
        )
    }
    
    /// Create sample mood history
    static var sampleHistory: [Mood] {
        [
            Mood(date: Date(), mood: .good, note: "Started the week well"),
            Mood(date: Calendar.current.date(byAdding: .day, value: -1, to: Date())!, mood: .okay, note: "Busy day but managed"),
            Mood(date: Calendar.current.date(byAdding: .day, value: -2, to: Date())!, mood: .amazing, note: "Great meditation session"),
            Mood(date: Calendar.current.date(byAdding: .day, value: -3, to: Date())!, mood: .struggling, note: "Felt overwhelmed but reached out"),
        ]
    }
}