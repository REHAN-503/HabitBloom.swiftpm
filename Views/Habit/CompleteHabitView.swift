//
//  CompleteHabitView.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI
import AudioToolbox

/// View shown when completing a habit with celebration animation
struct CompleteHabitView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var showCelebration = false
    @State private var showConfetti = false
    @State private var showMoodSelection = false
    @State private var scale: CGFloat = 0.5
    @State private var rotation: Double = -10
    @State private var confettiPositions: [CGPoint] = []
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Constants.Colors.lightGreen.opacity(0.4),
                    Constants.Colors.softYellow.opacity(0.3)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: Constants.Dimensions.paddingLarge) {
                Spacer()
                
                // Celebration animation
                ZStack {
                    // Confetti particles
                    ForEach(0..<15, id: \.self) { index in
                        Circle()
                            .fill(getConfettiColor(index))
                            .frame(width: 8, height: 8)
                            .offset(
                                x: showConfetti ? confettiPositions[index].x : 0,
                                y: showConfetti ? confettiPositions[index].y : 0
                            )
                            .opacity(showConfetti ? 1 : 0)
                    }
                    
                    // Main celebration icon
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 100))
                        .foregroundColor(Constants.Colors.success)
                        .scaleEffect(scale)
                        .rotationEffect(.degrees(rotation))
                        .opacity(showCelebration ? 1 : 0)
                }
                .frame(height: 200)
                
                // Success message
                VStack(spacing: Constants.Dimensions.paddingMedium) {
                    Text("Wonderful!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(Constants.Colors.primaryGreen)
                        .opacity(showCelebration ? 1 : 0)
                        .offset(y: showCelebration ? 0 : 20)
                    
                    Text(viewModel.getRandomCompletionMessage())
                        .font(.title2)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .opacity(showCelebration ? 1 : 0)
                        .offset(y: showCelebration ? 0 : 20)
                }
                .padding(.horizontal)
                
                Spacer()
                
                // Mood selection prompt
                VStack(spacing: Constants.Dimensions.paddingMedium) {
                    Text("How are you feeling right now?")
                        .font(.headline)
                        .foregroundColor(Constants.Colors.primaryGreen)
                        .opacity(showCelebration ? 1 : 0)
                        .offset(y: showCelebration ? 0 : 10)
                    
                    // Mood options
                    HStack(spacing: Constants.Dimensions.paddingSmall) {
                        ForEach(MoodType.allCases, id: \.self) { mood in
                            Button(action: {
                                // Save mood and complete habit
                                viewModel.completeHabitWithMood(mood)
                                presentationMode.wrappedValue.dismiss()
                            }) {
                                VStack(spacing: 4) {
                                    Text(mood.emoji)
                                        .font(.title2)
                                    
                                    Text(mood.rawValue)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                        .multilineTextAlignment(.center)
                                }
                                .frame(width: 60, height: 80)
                                .background(
                                    RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                                        .fill(Constants.Colors.softBackground)
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                                        .stroke(Constants.Colors.primaryGreen.opacity(0.3), lineWidth: 1)
                                )
                            }
                        }
                    }
                    .opacity(showCelebration ? 1 : 0)
                    .offset(y: showCelebration ? 0 : 10)
                }
                .padding(.horizontal)
                
                // Skip mood option
                Button("Complete without mood check-in") {
                    viewModel.completeHabit()
                    presentationMode.wrappedValue.dismiss()
                }
                .font(.subheadline)
                .foregroundColor(Constants.Colors.primaryGreen)
                .padding()
                .opacity(showCelebration ? 1 : 0)
                .offset(y: showCelebration ? 0 : 10)
                
                Spacer()
            }
        }
        .onAppear {
            // Trigger haptic feedback
            AudioServicesPlaySystemSound(1520) // Light haptic
            AudioServicesPlaySystemSound(1104) // Success sound
            
            // Initialize confetti positions
            confettiPositions = (0..<15).map { _ in
                CGPoint(
                    x: CGFloat.random(in: -150...150),
                    y: CGFloat.random(in: -200...200)
                )
            }
            
            // Animate celebration
            withAnimation(.spring(response: 0.6, dampingFraction: 0.6)) {
                showCelebration = true
                scale = 1.0
                rotation = 0
            }
            
            withAnimation(.easeOut(duration: 1.0).delay(0.3)) {
                showConfetti = true
            }
        }
        .accessibilityElement(children: .combine)
    }
    
    // MARK: - Helper Methods
    private func getConfettiColor(_ index: Int) -> Color {
        let colors: [Color] = [
            Constants.Colors.primaryGreen,
            Constants.Colors.softGreen,
            Constants.Colors.warmOrange,
            Constants.Colors.softPink,
            Constants.Colors.calmBlue
        ]
        return colors[index % colors.count]
    }
}

// MARK: - Previews
struct CompleteHabitView_Previews: PreviewProvider {
    static var previews: some View {
        CompleteHabitView()
            .environmentObject(HabitViewModel())
    }
}