//
//  MotivationCard.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

/// A gentle card displaying motivational messages
struct MotivationCard: View {
    let message: String
    let iconName: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: Constants.Dimensions.paddingMedium) {
            HStack {
                Image(systemName: iconName)
                    .foregroundColor(Constants.Colors.softGreen)
                    .font(.title2)
                Spacer()
            }
            
            Text(message)
                .font(.body)
                .foregroundColor(.primary)
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(Constants.Dimensions.paddingMedium)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Motivational message: \(message)")
    }
}

// MARK: - Previews
struct MotivationCard_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 20) {
            MotivationCard(
                message: "Every small step you take toward showing up for yourself matters deeply.",
                iconName: "heart.fill"
            )
            
            MotivationCard(
                message: "Your worth isn't measured by perfect streaks. It's measured by your willingness to begin again.",
                iconName: "hand.raised.fill"
            )
        }
        .padding()
    }
}