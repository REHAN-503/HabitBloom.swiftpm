//
//  WhyHabitsView.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

/// Second onboarding screen explaining the purpose of habits
struct WhyHabitsView: View {
    @State private var showContent = false
    @State private var slideInOffset: CGFloat = 50
    
    var body: some View {
        VStack(spacing: Constants.Dimensions.paddingLarge) {
            Spacer()
            
            // Illustration
            VStack(spacing: Constants.Dimensions.paddingMedium) {
                Image(systemName: "heart.text.square.fill")
                    .font(.system(size: 80))
                    .foregroundColor(Constants.Colors.warmOrange)
                
                Text("Why Habits Matter")
                    .font(.title)
                    .fontWeight(.semibold)
                    .foregroundColor(Constants.Colors.primaryGreen)
            }
            .opacity(showContent ? 1 : 0)
            .offset(y: showContent ? 0 : slideInOffset)
            
            // Purpose explanation
            VStack(alignment: .leading, spacing: Constants.Dimensions.paddingMedium) {
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "sparkles")
                        .foregroundColor(Constants.Colors.softGreen)
                        .font(.title3)
                    Text("Habits create space for what matters most in our busy lives.")
                        .font(.body)
                        .foregroundColor(.primary)
                }
                
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "arrow.clockwise")
                        .foregroundColor(Constants.Colors.warmOrange)
                        .font(.title3)
                    Text("Small, consistent actions compound into meaningful change over time.")
                        .font(.body)
                        .foregroundColor(.primary)
                }
                
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "hands.clap.fill")
                        .foregroundColor(Constants.Colors.softPink)
                        .font(.title3)
                    Text("This isn't about productivity pressure—it's about gentle self-care.")
                        .font(.body)
                        .foregroundColor(.primary)
                }
            }
            .opacity(showContent ? 1 : 0)
            .offset(y: showContent ? 0 : slideInOffset)
            
            Spacer()
            
            // Gentle reminder
            Text("We're here to support your journey, one kind step at a time.")
                .font(.subheadline)
                .foregroundColor(Constants.Colors.primaryGreen)
                .multilineTextAlignment(.center)
                .opacity(showContent ? 1 : 0)
                .offset(y: showContent ? 0 : 10)
        }
        .padding(.horizontal, Constants.Dimensions.paddingLarge)
        .onAppear {
            withAnimation(.easeOut(duration: 0.6).delay(0.2)) {
                showContent = true
            }
        }
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Previews
struct WhyHabitsView_Previews: PreviewProvider {
    static var previews: some View {
        WhyHabitsView()
    }
}