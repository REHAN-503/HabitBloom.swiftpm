//
//  HabitCardView.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

/// Card view displaying habit information and progress
struct HabitCardView: View {
    let habit: Habit
    @State private var showProgress = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: Constants.Dimensions.paddingMedium) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(habit.name)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(Constants.Colors.primaryGreen)
                    
                    Text("Started \(habit.formattedCreationDate)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                // Completion status
                if habit.isCompletedToday {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(Constants.Colors.success)
                        .font(.title2)
                } else {
                    Image(systemName: "circle")
                        .foregroundColor(Constants.Colors.primaryGreen.opacity(0.3))
                        .font(.title2)
                }
            }
            
            // Why section
            VStack(alignment: .leading, spacing: 4) {
                Text("Why this matters:")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(Constants.Colors.primaryGreen)
                
                Text("\"\(habit.why)\"")
                    .font(.body)
                    .italic()
                    .foregroundColor(.secondary)
                    .lineSpacing(2)
            }
            
            // Progress visualization
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Your Progress")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(Constants.Colors.primaryGreen)
                    
                    Spacer()
                    
                    Text("\(habit.streak) day streak")
                        .font(.caption)
                        .foregroundColor(Constants.Colors.softGreen)
                }
                
                // Progress bar
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        // Background
                        RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusSmall)
                            .fill(Constants.Colors.primaryGreen.opacity(0.1))
                            .frame(height: 8)
                        
                        // Progress fill
                        RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusSmall)
                            .fill(LinearGradient(
                                gradient: Gradient(colors: [
                                    Constants.Colors.primaryGreen,
                                    Constants.Colors.softGreen
                                ]),
                                startPoint: .leading,
                                endPoint: .trailing
                            ))
                            .frame(width: getProgressWidth(for: geometry.size.width), height: 8)
                            .animation(.easeOut(duration: 1.0), value: showProgress)
                    }
                }
                .frame(height: 8)
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    showProgress = true
                }
            }
            
            // Last completed info
            if let lastCompleted = habit.lastCompleted {
                HStack {
                    Image(systemName: "calendar")
                        .foregroundColor(Constants.Colors.warmOrange)
                        .font(.caption)
                    
                    Text("Last completed: \(lastCompleted.relativeDateString)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(Constants.Dimensions.paddingMedium)

        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Habit: \(habit.name). \(habit.isCompletedToday ? "Completed today." : "Not completed today.") Streak: \(habit.streak) days.")
    }
    
    // MARK: - Helper Methods
    private func getProgressWidth(for totalWidth: CGFloat) -> CGFloat {
        guard showProgress else { return 0 }
        
        // Simple progress calculation - in a real app, this would be more sophisticated
        let progress = min(CGFloat(habit.streak) / CGFloat(max(30, habit.streak + 7)), 1.0)
        return totalWidth * progress
    }
}

// MARK: - Previews
struct HabitCardView_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 20) {
            HabitCardView(habit: Habit.sample)
            
            HabitCardView(habit: Habit(
                name: "Evening Journal",
                why: "To reflect on my day and process my thoughts",
                streak: 23,
                isCompletedToday: true
            ))
        }
        .padding()
    }
}