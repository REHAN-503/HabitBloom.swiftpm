//
//  ReadyView.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI
import AudioToolbox

/// Final onboarding screen with habit summary and start button
struct ReadyView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    let habitName: String
    let habitWhy: String
    @State private var showSummary = false
    @State private var showButton = false
    @State private var pulseScale: CGFloat = 1.0
    
    var body: some View {
        VStack(spacing: Constants.Dimensions.paddingLarge) {
            Spacer()
            
            // Celebration illustration
            ZStack {
                Circle()
                    .fill(Constants.Colors.softGreen.opacity(0.3))
                    .frame(width: 150, height: 150)
                
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 80))
                    .foregroundColor(Constants.Colors.success)
            }
            .scaleEffect(pulseScale)
            .onAppear {
                withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                    pulseScale = 1.1
                }
            }
            
            // Ready message
            VStack(spacing: Constants.Dimensions.paddingMedium) {
                Text("You're Ready!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(Constants.Colors.primaryGreen)
                    .opacity(showSummary ? 1 : 0)
                    .offset(y: showSummary ? 0 : 20)
                
                Text("Let's begin this gentle journey together.")
                    .font(.title3)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .opacity(showSummary ? 1 : 0)
                    .offset(y: showSummary ? 0 : 20)
            }
            
            // Habit preview (if created)
            if !habitName.isEmpty {
                VStack(spacing: Constants.Dimensions.paddingSmall) {
                    Text("Your Habit")
                        .font(.headline)
                        .foregroundColor(Constants.Colors.primaryGreen)
                        .opacity(showSummary ? 1 : 0)
                        .offset(y: showSummary ? 0 : 10)
                    
                    Text(habitName)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                        .multilineTextAlignment(.center)
                        .opacity(showSummary ? 1 : 0)
                        .offset(y: showSummary ? 0 : 10)
                    
                    if !habitWhy.isEmpty {
                        Text("\"\(habitWhy)\"")
                            .font(.body)
                            .italic()
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .opacity(showSummary ? 1 : 0)
                            .offset(y: showSummary ? 0 : 10)
                    }
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                        .fill(Constants.Colors.softBackground)
                )
                .opacity(showSummary ? 1 : 0)
                .offset(y: showSummary ? 0 : 20)
            }
            
            Spacer()
            
            // Encouraging message
            Text("Remember: progress over perfection, kindness over pressure.")
                .font(.subheadline)
                .foregroundColor(Constants.Colors.softGreen)
                .multilineTextAlignment(.center)
                .opacity(showSummary ? 1 : 0)
                .offset(y: showSummary ? 0 : 10)
            
            // Start button
            PrimaryButton(
                title: "Begin My Journey",
                action: {
                    // Trigger haptic feedback
                    AudioServicesPlaySystemSound(1520) // Light haptic
                    
                    // Create the habit if form is valid
                    if !habitName.isEmpty && !habitWhy.isEmpty {
                        viewModel.createHabit(name: habitName, why: habitWhy)
                    }
                },
                isEnabled: !habitName.isEmpty && !habitWhy.isEmpty
            )
            .opacity(showButton ? 1 : 0)
            .scaleEffect(showButton ? 1 : 0.8)
        }
        .padding(.horizontal, Constants.Dimensions.paddingLarge)
        .onAppear {
            // Animate content in sequence
            withAnimation(.easeOut(duration: 0.6)) {
                showSummary = true
            }
            
            withAnimation(.easeOut(duration: 0.4).delay(0.4)) {
                showButton = true
            }
        }
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Previews
struct ReadyView_Previews: PreviewProvider {
    static var previews: some View {
        ReadyView(habitName: "Sample Habit", habitWhy: "Sample reason")
            .environmentObject(HabitViewModel())
    }
}