//
//  PrimaryButton.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

/// A primary action button with gentle animations and haptic feedback
struct PrimaryButton: View {
    let title: String
    let action: () -> Void
    let isEnabled: Bool
    let isLoading: Bool
    
    @State private var isPressed = false
    
    init(
        title: String,
        action: @escaping () -> Void,
        isEnabled: Bool = true,
        isLoading: Bool = false
    ) {
        self.title = title
        self.action = action
        self.isEnabled = isEnabled
        self.isLoading = isLoading
    }
    
    var body: some View {
        Button(action: {
            if isEnabled && !isLoading {
                isPressed = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    isPressed = false
                }
                action()
            }
        }) {
            ZStack {
                // Button background
                RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusLarge)
                    .fill(isEnabled ? Constants.Colors.primaryGreen : Constants.Colors.gentleWarning.opacity(0.5))
                    .frame(height: Constants.Dimensions.buttonHeight)
                    .shadow(
                        color: isEnabled ? Constants.Colors.primaryGreen.opacity(0.3) : Color.clear,
                        radius: isPressed ? 8 : 4,
                        x: 0,
                        y: isPressed ? 2 : 4
                    )
                
                // Button content
                if isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        .scaleEffect(0.8)
                } else {
                    Text(title)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.horizontal, Constants.Dimensions.paddingMedium)
                }
            }
        }
        .scaleEffect(isPressed ? 0.96 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPressed)
        .disabled(!isEnabled || isLoading)
        .accessibilityLabel(title)
        .accessibilityHint(isEnabled ? "Tap to proceed" : "Button is disabled")
    }
}

// MARK: - Previews
struct PrimaryButton_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 20) {
            PrimaryButton(title: "Get Started", action: {})
            
            PrimaryButton(title: "Complete Habit", action: {}, isEnabled: false)
            
            PrimaryButton(title: "Loading...", action: {}, isLoading: true)
        }
        .padding()
    }
}