//
//  HabitDetailView.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

/// Detailed view showing comprehensive habit information
struct HabitDetailView: View {
    let habit: Habit
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var viewModel: HabitViewModel
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: Constants.Dimensions.paddingLarge) {
                    // Header section
                    VStack(spacing: Constants.Dimensions.paddingMedium) {
                        Text(habit.name)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(Constants.Colors.primaryGreen)
                            .multilineTextAlignment(.center)
                        
                        Text("\"\(habit.why)\"")
                            .font(.body)
                            .italic()
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .padding()
                    
                    // Stats cards
                    HStack(spacing: Constants.Dimensions.paddingMedium) {
                        StatCard(
                            title: "Current Streak",
                            value: "\(habit.streak)",
                            subtitle: "days",
                            icon: "flame.fill",
                            color: Constants.Colors.warmOrange
                        )
                        
                        StatCard(
                            title: "Total Completed",
                            value: "\(habit.completedDates.count)",
                            subtitle: "times",
                            icon: "checkmark.circle.fill",
                            color: Constants.Colors.success
                        )
                    }
                    .padding(.horizontal)
                    
                    // Progress visualization
                    ProgressVisualizationView(habit: habit)
                        .padding(.horizontal)
                    
                    // Recent completions
                    if !habit.completedDates.isEmpty {
                        VStack(alignment: .leading, spacing: Constants.Dimensions.paddingSmall) {
                            Text("Recent Completions")
                                .font(.headline)
                                .foregroundColor(Constants.Colors.primaryGreen)
                                .padding(.horizontal)
                            
                            ForEach(getRecentCompletions(), id: \.self) { date in
                                HStack {
                                    Image(systemName: "calendar")
                                        .foregroundColor(Constants.Colors.softGreen)
                                    
                                    Text(date.formattedDate)
                                        .font(.body)
                                        .foregroundColor(.primary)
                                    
                                    Spacer()
                                    
                                    if date.isToday() {
                                        Text("Today")
                                            .font(.caption)
                                            .foregroundColor(Constants.Colors.success)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 4)
                                            .background(
                                                Capsule()
                                                    .fill(Constants.Colors.success.opacity(0.1))
                                            )
                                    }
                                }
                                .padding(.horizontal)
                                .padding(.vertical, 8)
                                .background(
                                    RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusSmall)
                                        .fill(Constants.Colors.softBackground)
                                )
                                .padding(.horizontal)
                            }
                        }
                    }
                    
                    // Encouragement message
                    if let streak = viewModel.currentStreak {
                        MotivationCard(
                            message: streak.encouragementMessage,
                            iconName: "heart.fill"
                        )
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Close") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
    }
    
    // MARK: - Helper Methods
    private func getRecentCompletions() -> [Date] {
        habit.completedDates
            .sorted(by: >)
            .prefix(7)
            .map { $0 }
    }
}

// MARK: - Stat Card Component
struct StatCard: View {
    let title: String
    let value: String
    let subtitle: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
            
            VStack(spacing: 2) {
                Text(value)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(color)
                
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                
                Text(subtitle)
                    .font(.caption2)
                    .foregroundColor(.secondary)
                    .opacity(0.7)
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                .fill(Constants.Colors.softBackground)
        )
    }
}

// MARK: - Previews
struct HabitDetailView_Previews: PreviewProvider {
    static var previews: some View {
        HabitDetailView(habit: Habit.sample)
            .environmentObject(HabitViewModel())
    }
}