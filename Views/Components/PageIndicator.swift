//
//  PageIndicator.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

/// A gentle page indicator for onboarding screens
struct PageIndicator: View {
    let currentPage: Int
    let totalPages: Int
    
    var body: some View {
        HStack(spacing: Constants.Dimensions.onboardingIndicatorSpacing) {
            ForEach(0..<totalPages, id: \.self) { index in
                Circle()
                    .fill(index == currentPage ? Constants.Colors.primaryGreen : Constants.Colors.primaryGreen.opacity(0.3))
                    .frame(width: Constants.Dimensions.onboardingIndicatorSize, height: Constants.Dimensions.onboardingIndicatorSize)
                    .animation(.easeInOut(duration: 0.2), value: currentPage)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Page \(currentPage + 1) of \(totalPages)")
    }
}

// MARK: - Previews
struct PageIndicator_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 30) {
            PageIndicator(currentPage: 0, totalPages: 4)
            PageIndicator(currentPage: 1, totalPages: 4)
            PageIndicator(currentPage: 2, totalPages: 4)
            PageIndicator(currentPage: 3, totalPages: 4)
        }
        .padding()
    }
}