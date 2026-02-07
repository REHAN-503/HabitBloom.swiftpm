//
//  OnboardingContainerView.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

/// Container view managing the onboarding flow with swipe gestures and glassy design
struct OnboardingContainerView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    
    // MARK: - State
    @State private var currentPage = 0
    @State private var dragOffset: CGFloat = 0
    @State private var isAnimating = false
    @State private var habitName = ""
    @State private var habitWhy = ""
    
    // MARK: - Constants
    private let totalPages = 4
    private let pageWidth: CGFloat = UIScreen.main.bounds.width
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Animated Glassy Background
                GlassyBackground()
                
                VStack(spacing: 0) {
                    // Header with skip button
                    headerView(geometry: geometry)
                    
                    // Page content
                    ZStack {
                        // Welcome Page
                        if currentPage == 0 {
                            WelcomeView()
                                .padding(.top)
                                .offset(x: getOffset(for: 0))
                        }
                        
                        // Why Habits Page
                        if currentPage == 1 {
                            WhyHabitsView()
                                .padding(.top)
                                .offset(x: getOffset(for: 1))
                        }
                        
                        // Create Habit Page
                        if currentPage == 2 {
                            CreateHabitView(habitName: $habitName, habitWhy: $habitWhy)
                                .padding(.top)
                                .offset(x: getOffset(for: 2))
                        }
                        
                        // Ready Page
                        if currentPage == 3 {
                            ReadyView(habitName: habitName, habitWhy: habitWhy)
                                .padding(.top)
                                .offset(x: getOffset(for: 3))
                        }
                    }
                    .frame(width: geometry.size.width, height: geometry.size.height - 140)
                    .contentShape(Rectangle()) // Ensure gesture works on empty areas
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                handleDragChanged(value: value)
                            }
                            .onEnded { value in
                                handleDragEnded(value: value)
                            }
                    )
                    
                    // Footer Navigation
                    footerView(geometry: geometry)
                }
            }
        }
        .statusBar(hidden: true)
    }
    
    // MARK: - Subviews
    
    private func headerView(geometry: GeometryProxy) -> some View {
        HStack {
            Spacer()
            
            Button(action: {
                withAnimation {
                    viewModel.completeOnboarding()
                }
            }) {
                    Text("Skip")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(Constants.Colors.primaryGreen)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(.ultraThinMaterial)
                        .clipShape(Capsule())
                }
                .padding(.trailing)
        }
        .padding(.top, geometry.safeAreaInsets.top + 8)
        .frame(height: 50)
    }
    
    private func footerView(geometry: GeometryProxy) -> some View {
        VStack(spacing: Constants.Dimensions.paddingMedium) {
            PageIndicator(currentPage: currentPage, totalPages: totalPages)
                .frame(height: 20)
            
            HStack {
                // Back Button
                if currentPage > 0 {
                    Button(action: {
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                            currentPage = max(0, currentPage - 1)
                        }
                    }) {
                        HStack {
                            Image(systemName: "chevron.left")
                            Text("Back")
                        }
                        .font(.headline)
                        .foregroundColor(Constants.Colors.primaryGreen)
                        .padding()
                    }
                } else {
                    Spacer().frame(width: 80) // Placeholder for alignment
                }
                
                Spacer()
                
                // Next Button
                if currentPage < totalPages - 1 {
                    Button(action: {
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                            currentPage = min(totalPages - 1, currentPage + 1)
                        }
                    }) {
                        HStack {
                            Text("Next")
                            Image(systemName: "chevron.right")
                        }
                        .font(.headline)
                        .foregroundColor(Constants.Colors.primaryGreen)
                        .padding()
                    }
                } else {
                    Spacer().frame(width: 80) // Placeholder
                }
            }
            .padding(.horizontal)
        }
        .padding(.bottom, geometry.safeAreaInsets.bottom + 10)
        .background(.ultraThinMaterial)
        .cornerRadius(30, corners: [.topLeft, .topRight])
    }
    
    // MARK: - Helper Methods
    private func getOffset(for page: Int) -> CGFloat {
        let pageOffset = CGFloat(page - currentPage) * pageWidth
        return pageOffset + dragOffset
    }
    
    private func handleDragChanged(value: DragGesture.Value) {
        guard !isAnimating else { return }
        
        let translation = value.translation.width
        let velocity = value.velocity.width
        
        // Calculate drag offset with velocity influence
        dragOffset = translation * (1 - abs(translation) / (pageWidth * 2))
        
        // Add velocity effect for natural feel
        if abs(velocity) > 500 {
            dragOffset += velocity * 0.05
        }
    }
    
    private func handleDragEnded(value: DragGesture.Value) {
        guard !isAnimating else { return }
        
        isAnimating = true
        
        let threshold: CGFloat = pageWidth * 0.25 // Slightly lower threshold
        let velocityThreshold: CGFloat = 300
        
        let translation = value.translation.width
        let velocity = value.velocity.width
        
        let shouldMove = abs(translation) > threshold || abs(velocity) > velocityThreshold
        
        if shouldMove {
            if (translation > 0 || velocity > velocityThreshold) && currentPage > 0 {
                // Swipe right - go to previous page
                withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                    currentPage = max(0, currentPage - 1)
                    dragOffset = 0
                }
            } else if (translation < 0 || velocity < -velocityThreshold) && currentPage < totalPages - 1 {
                // Swipe left - go to next page
                withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                    currentPage = min(totalPages - 1, currentPage + 1)
                    dragOffset = 0
                }
            } else {
                // Snap back
                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                    dragOffset = 0
                }
            }
        } else {
            // Snap back
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                dragOffset = 0
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            isAnimating = false
        }
    }
}

// Extension for corner radius on specific corners
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

struct OnboardingContainerView_Previews: PreviewProvider {
    static var previews: some View {
        OnboardingContainerView()
            .environmentObject(HabitViewModel())
    }
}