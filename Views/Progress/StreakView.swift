//
//  StreakView.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

/// View for displaying detailed streak information and achievements
struct StreakView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var showGrowthAnimation = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: Constants.Dimensions.paddingLarge) {
                    // Header with current streak
                    CurrentStreakHeader()
                        .padding(.horizontal)
                    
                    // Growth visualization
                    GrowthVisualization()
                        .padding(.horizontal)
                    
                    // Milestone achievements
                    MilestoneAchievements()
                        .padding(.horizontal)
                    
                    // Streak history
                    StreakHistory()
                        .padding(.horizontal)
                    
                    // Encouragement message
                    if let streak = viewModel.currentStreak {
                        MotivationCard(
                            message: streak.encouragementMessage,
                            iconName: "sparkles"
                        )
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
            .navigationBarTitle("Your Streak", displayMode: .inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - Current Streak Header
struct CurrentStreakHeader: View {
    @EnvironmentObject var viewModel: HabitViewModel
    
    var body: some View {
        VStack(spacing: Constants.Dimensions.paddingMedium) {
            // Flame icon
            Image(systemName: "flame.fill")
                .font(.system(size: 80))
                .foregroundColor(Constants.Colors.warmOrange)
                .shadow(color: Constants.Colors.warmOrange.opacity(0.5), radius: 10, x: 0, y: 0)
            
            // Streak numbers
            VStack(spacing: 8) {
                if let streak = viewModel.currentStreak {
                    Text("\(streak.currentStreak)")
                        .font(.system(size: 70, weight: .bold, design: .rounded))
                        .foregroundColor(Constants.Colors.primaryGreen)
                        .contentTransition(.numericText())
                    
                    Text("day streak")
                        .font(.title2)
                        .foregroundColor(Constants.Colors.primaryGreen)
                        .fontWeight(.medium)
                }
                
                if let longestStreak = viewModel.currentStreak?.longestStreak,
                   longestStreak > (viewModel.currentStreak?.currentStreak ?? 0) {
                    Text("Personal best: \(longestStreak) days")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusLarge)
                .fill(Constants.Colors.softBackground)
        )
    }
}

// MARK: - Growth Visualization
struct GrowthVisualization: View {
    @EnvironmentObject var viewModel: HabitViewModel
    @State private var showGrowth = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: Constants.Dimensions.paddingMedium) {
            Text("Your Growth Journey")
                .font(.headline)
                .foregroundColor(Constants.Colors.primaryGreen)
            
            // Timeline visualization
            VStack(alignment: .leading, spacing: 12) {
                ForEach(getGrowthStages(), id: \.name) { stage in
                    GrowthStageView(stage: stage, isUnlocked: stage.isUnlocked)
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                .fill(Constants.Colors.softBackground)
        )
        .onAppear {
            withAnimation(.easeOut(duration: 1.0)) {
                showGrowth = true
            }
        }
    }
    
    private func getGrowthStages() -> [GrowthStage] {
        guard let streak = viewModel.currentStreak else {
            return GrowthStage.allCases
        }
        
        return GrowthStage.allCases.map { stage in
            var modifiedStage = stage
            modifiedStage.isUnlocked = streak.currentStreak >= stage.requiredDays
            return modifiedStage
        }
    }
}

// MARK: - Growth Stage
struct GrowthStage: Identifiable {
    let id = UUID()
    let name: String
    let requiredDays: Int
    let description: String
    let emoji: String
    var isUnlocked: Bool
    
    static let allCases: [GrowthStage] = [
        GrowthStage(name: "Seed", requiredDays: 1, description: "Every journey begins with a single step", emoji: "🌱", isUnlocked: false),
        GrowthStage(name: "Sprout", requiredDays: 3, description: "Small signs of growth are appearing", emoji: "🌿", isUnlocked: false),
        GrowthStage(name: "Seedling", requiredDays: 7, description: "Consistency is building momentum", emoji: "🪴", isUnlocked: false),
        GrowthStage(name: "Plant", requiredDays: 15, description: "Strong foundations are forming", emoji: "🌳", isUnlocked: false),
        GrowthStage(name: "Flowering", requiredDays: 30, description: "Beautiful progress is blooming", emoji: "🌸", isUnlocked: false),
        GrowthStage(name: "Thriving", requiredDays: 60, description: "Habit has become part of your routine", emoji: "🌺", isUnlocked: false),
        GrowthStage(name: "Blooming", requiredDays: 90, description: "Exceptional consistency and dedication", emoji: "🌻", isUnlocked: false),
        GrowthStage(name: "Master", requiredDays: 180, description: "Half a year of unwavering commitment", emoji: "👑", isUnlocked: false),
        GrowthStage(name: "Legend", requiredDays: 365, description: "A full year of showing up for yourself", emoji: "🌟", isUnlocked: false)
    ]
}

// MARK: - Growth Stage View
struct GrowthStageView: View {
    let stage: GrowthStage
    let isUnlocked: Bool
    
    var body: some View {
        HStack(spacing: Constants.Dimensions.paddingMedium) {
            // Emoji
            Text(stage.emoji)
                .font(.title2)
                .opacity(isUnlocked ? 1.0 : 0.3)
                .scaleEffect(isUnlocked ? 1.1 : 1.0)
                .animation(.easeInOut(duration: 0.3), value: isUnlocked)
            
            // Text content
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(stage.name)
                        .font(.headline)
                        .foregroundColor(isUnlocked ? Constants.Colors.primaryGreen : .secondary)
                        .fontWeight(isUnlocked ? .semibold : .regular)
                    
                    if isUnlocked {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(Constants.Colors.success)
                            .font(.caption)
                    }
                }
                
                Text(stage.description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                
                Text("\(stage.requiredDays) days")
                    .font(.caption)
                    .foregroundColor(isUnlocked ? Constants.Colors.warmOrange : .secondary)
                    .fontWeight(.medium)
            }
            
            Spacer()
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
        .background(
            RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusSmall)
                .fill(isUnlocked ? Constants.Colors.primaryGreen.opacity(0.05) : Color.clear)
        )
    }
}

// MARK: - Milestone Achievements
struct MilestoneAchievements: View {
    @EnvironmentObject var viewModel: HabitViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: Constants.Dimensions.paddingMedium) {
            Text("Milestone Achievements")
                .font(.headline)
                .foregroundColor(Constants.Colors.primaryGreen)
            
            let milestones = getUnlockedMilestones()
            
            if milestones.isEmpty {
                Text("Complete your first day to unlock your first milestone!")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()
            } else {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: Constants.Dimensions.paddingSmall) {
                    ForEach(milestones.prefix(6), id: \.days) { milestone in
                        MilestoneBadge(milestone: milestone)
                    }
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                .fill(Constants.Colors.softBackground)
        )
    }
    
    private func getUnlockedMilestones() -> [StreakMilestone] {
        guard let streak = viewModel.currentStreak else { return [] }
        
        return StreakMilestone.allCases.filter { $0.days <= streak.currentStreak }
    }
}

// MARK: - Streak Milestone
struct StreakMilestone: Identifiable {
    let id = UUID()
    let days: Int
    let title: String
    let emoji: String
    let description: String
    
    static let allCases: [StreakMilestone] = [
        StreakMilestone(days: 1, title: "First Step", emoji: "👟", description: "Started the journey"),
        StreakMilestone(days: 3, title: "Building Momentum", emoji: "🏃", description: "Three days strong"),
        StreakMilestone(days: 7, title: "Weekly Warrior", emoji: "⚔️", description: "One week completed"),
        StreakMilestone(days: 14, title: "Fortnight Focus", emoji: "📅", description: "Two weeks of dedication"),
        StreakMilestone(days: 30, title: "Monthly Master", emoji: "🏆", description: "One month strong"),
        StreakMilestone(days: 60, title: "Bi-Monthly Boss", emoji: "👑", description: "Two months of consistency"),
        StreakMilestone(days: 90, title: "Quarterly Champion", emoji: "🎯", description: "Three months committed"),
        StreakMilestone(days: 180, title: "Half-Year Hero", emoji: "⭐", description: "Six months strong"),
        StreakMilestone(days: 365, title: "Yearly Legend", emoji: "🌟", description: "Full year of dedication")
    ]
}

// MARK: - Milestone Badge
struct MilestoneBadge: View {
    let milestone: StreakMilestone
    
    var body: some View {
        VStack(spacing: 6) {
            Text(milestone.emoji)
                .font(.title2)
            
            Text("\(milestone.days)d")
                .font(.subheadline)
                .fontWeight(.bold)
                .foregroundColor(Constants.Colors.primaryGreen)
            
            Text(milestone.title)
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                .fill(Constants.Colors.primaryGreen.opacity(0.1))
        )
        .overlay(
            RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                .stroke(Constants.Colors.primaryGreen, lineWidth: 1)
        )
    }
}

// MARK: - Streak History
struct StreakHistory: View {
    @EnvironmentObject var viewModel: HabitViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: Constants.Dimensions.paddingMedium) {
            Text("Streak History")
                .font(.headline)
                .foregroundColor(Constants.Colors.primaryGreen)
            
            if let habit = viewModel.currentHabit, !habit.completedDates.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Recent completions:")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    ForEach(getRecentCompletions(), id: \.self) { date in
                        HStack {
                            Circle()
                                .fill(Constants.Colors.success)
                                .frame(width: 8, height: 8)
                            
                            Text(date.relativeDateString)
                                .font(.body)
                                .foregroundColor(.primary)
                            
                            Spacer()
                            
                            Text(date.formattedDate)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            } else {
                Text("Complete your habit to start building your streak history.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                .fill(Constants.Colors.softBackground)
        )
    }
    
    private func getRecentCompletions() -> [Date] {
        guard let habit = viewModel.currentHabit else { return [] }
        return habit.completedDates
            .sorted(by: >)
            .prefix(10)
            .map { $0 }
    }
}

// MARK: - Previews
struct StreakView_Previews: PreviewProvider {
    static var previews: some View {
        StreakView()
            .environmentObject(HabitViewModel())
    }
}