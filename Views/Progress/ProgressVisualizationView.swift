//
//  ProgressVisualizationView.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

/// Visual representation of habit progress
struct ProgressVisualizationView: View {
    let habit: Habit
    @State private var showGrowth = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: Constants.Dimensions.paddingMedium) {
            Text("Your Growth Journey")
                .font(.headline)
                .foregroundColor(Constants.Colors.primaryGreen)
            
            // Plant growth visualization
            ZStack {
                // Pot
                RoundedRectangle(cornerRadius: 8)
                    .fill(Constants.Colors.warmOrange.opacity(0.3))
                    .frame(height: 20)
                    .offset(y: 60)
                
                // Soil
                Capsule()
                    .fill(Constants.Colors.primaryGreen.opacity(0.2))
                    .frame(width: 80, height: 30)
                    .offset(y: 45)
                
                // Plant stem
                RoundedRectangle(cornerRadius: 4)
                    .fill(LinearGradient(
                        gradient: Gradient(colors: [
                            Constants.Colors.primaryGreen,
                            Constants.Colors.softGreen
                        ]),
                        startPoint: .bottom,
                        endPoint: .top
                    ))
                    .frame(width: 8, height: getStemHeight())
                    .offset(y: getStemOffset())
                    .animation(.spring(response: 1.0, dampingFraction: 0.6), value: showGrowth)
                
                // Leaves
                ForEach(0..<min(habit.streak / 3, 5), id: \.self) { index in
                    LeafView(index: index, streak: habit.streak)
                        .opacity(showGrowth ? 1 : 0)
                        .animation(
                            .easeOut(duration: 0.5).delay(Double(index) * 0.2),
                            value: showGrowth
                        )
                }
                
                // Flower (appears at higher streaks)
                if habit.streak >= 15 {
                    FlowerView()
                        .opacity(showGrowth ? 1 : 0)
                        .animation(.easeOut(duration: 0.8).delay(0.7), value: showGrowth)
                }
            }
            .frame(height: 150)
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    showGrowth = true
                }
            }
            
            // Stats
            HStack {
                VStack(spacing: 4) {
                    Text("\(habit.streak)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(Constants.Colors.primaryGreen)
                    Text("Current Days")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                VStack(spacing: 4) {
                    Text("\(getGrowthStage())")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(Constants.Colors.warmOrange)
                    Text("Growth Stage")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                .fill(Constants.Colors.softBackground)
        )
    }
    
    // MARK: - Helper Methods
    private func getStemHeight() -> CGFloat {
        guard showGrowth else { return 0 }
        // Scale height based on streak (max 100 points)
        let maxHeight: CGFloat = 80
        let progress = min(CGFloat(habit.streak) / 100.0, 1.0)
        return maxHeight * progress
    }
    
    private func getStemOffset() -> CGFloat {
        (150 - getStemHeight()) / 2 - 20
    }
    
    private func getGrowthStage() -> String {
        switch habit.streak {
        case 0..<3: return "Seed"
        case 3..<7: return "Sprout"
        case 7..<15: return "Seedling"
        case 15..<30: return "Plant"
        case 30..<60: return "Flowering"
        case 60..<100: return "Thriving"
        default: return "Blooming"
        }
    }
}

// MARK: - Leaf View Component
struct LeafView: View {
    let index: Int
    let streak: Int
    
    var body: some View {
        Ellipse()
            .fill(Constants.Colors.primaryGreen)
            .frame(width: 16, height: 8)
            .offset(
                x: getLeafOffset().x,
                y: getLeafOffset().y
            )
            .rotationEffect(.degrees(getLeafRotation()))
    }
    
    private func getLeafOffset() -> (x: CGFloat, y: CGFloat) {
        let baseHeight = 80.0
        let progress = min(CGFloat(streak) / 100.0, 1.0)
        let currentHeight = baseHeight * progress
        
        let positions: [(CGFloat, CGFloat)] = [
            (-20, -20), (20, -35), (-15, -50), (25, -65), (-10, -80)
        ]
        
        let position = positions[min(index, positions.count - 1)]
        return (
            x: position.0,
            y: (150 - currentHeight) / 2 - 20 + position.1
        )
    }
    
    private func getLeafRotation() -> Double {
        let rotations: [Double] = [-30, 25, -20, 35, -15]
        return rotations[min(index, rotations.count - 1)]
    }
}

// MARK: - Flower View Component
struct FlowerView: View {
    var body: some View {
        ZStack {
            // Petals
            ForEach(0..<5, id: \.self) { index in
                Capsule()
                    .fill(Constants.Colors.warmOrange)
                    .frame(width: 12, height: 20)
                    .offset(x: 0, y: -15)
                    .rotationEffect(.degrees(Double(index) * 72))
            }
            
            // Center
            Circle()
                .fill(Constants.Colors.softYellow)
                .frame(width: 10, height: 10)
        }
        .offset(x: 0, y: 20)
    }
}

// MARK: - Previews
struct ProgressVisualizationView_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 20) {
            ProgressVisualizationView(habit: Habit.sample)
            
            ProgressVisualizationView(habit: Habit(
                name: "Evening Journal",
                why: "To reflect on my day",
                streak: 25,
                isCompletedToday: true
            ))
        }
        .padding()
    }
}