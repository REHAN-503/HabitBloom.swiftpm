//
//  WelcomeView.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

/// First onboarding screen with welcoming message
struct WelcomeView: View {
    @State private var showContent = false
    @State private var floatOffset: CGFloat = 0
    
    var body: some View {
        VStack(spacing: Constants.Dimensions.paddingLarge) {
            Spacer()
            
            // App Icon/Illustration
            ZStack {
                Circle()
                    .fill(Constants.Colors.softGreen.opacity(0.2))
                    .frame(width: 120, height: 120)
                
                Image(systemName: "leaf.fill")
                    .font(.system(size: 60))
                    .foregroundColor(Constants.Colors.primaryGreen)
            }
            .offset(y: floatOffset)
            .onAppear {
                withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                    floatOffset = -10
                }
            }
            
            // Welcome Text
            VStack(spacing: Constants.Dimensions.paddingMedium) {
                Text(Constants.Messages.welcomeTitle)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(Constants.Colors.primaryGreen)
                    .multilineTextAlignment(.center)
                    .opacity(showContent ? 1 : 0)
                    .offset(y: showContent ? 0 : 20)
                
                Text(Constants.Messages.welcomeMessage)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .opacity(showContent ? 1 : 0)
                    .offset(y: showContent ? 0 : 20)
            }
            
            Spacer()
            
            // Gentle encouragement
            Text("No pressure, no judgment—just a safe space to grow.")
                .font(.subheadline)
                .foregroundColor(Constants.Colors.softGreen)
                .multilineTextAlignment(.center)
                .opacity(showContent ? 1 : 0)
                .offset(y: showContent ? 0 : 10)
        }
        .padding(.horizontal, Constants.Dimensions.paddingLarge)
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                showContent = true
            }
        }
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Previews
struct WelcomeView_Previews: PreviewProvider {
    static var previews: some View {
        WelcomeView()
    }
}