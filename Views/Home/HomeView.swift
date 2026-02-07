//
//  HomeView.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

/// Main home screen displaying today's habit and progress
struct HomeView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    
    // MARK: - State
    @State private var showHabitDetail = false
    @State private var showMoodHistory = false
    @State private var showStreakView = false
    @State private var animateContent = false
    
    var body: some View {
        NavigationView {
            ZStack {
                // Animated Glassy Background
                GlassyBackground()
                
                // Main Scrollable Content
                ScrollView(showsIndicators: false) {
                    VStack(spacing: Constants.Dimensions.paddingLarge) {
                        
                        // Header Section
                        headerSection
                            .opacity(animateContent ? 1 : 0)
                            .offset(y: animateContent ? 0 : 20)
                        
                        // Motivation Card
                        if !viewModel.todaysMotivationalMessage.isEmpty {
                            GlassyCard {
                                MotivationCard(
                                    message: viewModel.todaysMotivationalMessage,
                                    iconName: "sparkles"
                                )
                            }
                            .opacity(animateContent ? 1 : 0)
                            .offset(y: animateContent ? 0 : 20)
                            .animation(.easeOut(duration: 0.5).delay(0.1), value: animateContent)
                        }
                        
                        // Habit Progress Section
                        if let habit = viewModel.currentHabit {
                            VStack(alignment: .leading, spacing: Constants.Dimensions.paddingMedium) {
                                Text("TODAY'S FOCUS")
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    .foregroundColor(.secondary)
                                    .padding(.leading, 4)
                                
                                GlassyCard {
                                    HabitCardView(habit: habit)
                                }
                                .onTapGesture {
                                    showHabitDetail = true
                                }
                            }
                            .opacity(animateContent ? 1 : 0)
                            .offset(y: animateContent ? 0 : 20)
                            .animation(.easeOut(duration: 0.5).delay(0.2), value: animateContent)
                        } else {
                            // Empty State (Should rarely happen if onboarding works)
                            emptyStateView
                        }
                        
                        // Action Button
                        if viewModel.canCompleteHabit, let habit = viewModel.currentHabit {
                            PrimaryButton(
                                title: "Complete Today",
                                action: {
                                    withAnimation {
                                        viewModel.completeHabit()
                                    }
                                }
                            )
                            .padding(.top)
                            .opacity(animateContent ? 1 : 0)
                            .offset(y: animateContent ? 0 : 20)
                            .animation(.easeOut(duration: 0.5).delay(0.3), value: animateContent)
                        } else if let habit = viewModel.currentHabit, habit.isCompletedToday {
                             completedStateView
                                .opacity(animateContent ? 1 : 0)
                                .offset(y: animateContent ? 0 : 20)
                                .animation(.easeOut(duration: 0.5).delay(0.3), value: animateContent)
                        }

                        // Mood & Stats Grid
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                            // Mood Button
                            Button {
                                viewModel.showMoodSelection()
                            } label: {
                                GlassyCard {
                                    VStack(spacing: 12) {
                                        Image(systemName: viewModel.todaysMood != nil ? "face.smiling.fill" : "face.smiling")
                                            .font(.system(size: 30))
                                            .foregroundColor(Constants.Colors.warmOrange)
                                        
                                        Text(viewModel.todaysMood != nil ? "Mood Logged" : "Log Mood")
                                            .font(.headline)
                                            .foregroundColor(.primary)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 8)
                                }
                            }
                            
                            // Streak Button
                            Button {
                                showStreakView = true
                            } label: {
                                GlassyCard {
                                    VStack(spacing: 12) {
                                        Image(systemName: "flame.fill")
                                            .font(.system(size: 30))
                                            .foregroundColor(Constants.Colors.encouragement)
                                        
                                        Text("\(viewModel.currentStreak?.formattedStreak ?? "0 Days")")
                                            .font(.headline)
                                            .foregroundColor(.primary)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 8)
                                }
                            }
                        }
                        .padding(.top)
                        .opacity(animateContent ? 1 : 0)
                        .offset(y: animateContent ? 0 : 20)
                        .animation(.easeOut(duration: 0.5).delay(0.4), value: animateContent)
                        
                        Spacer(minLength: 50)
                    }
                    .padding(Constants.Dimensions.paddingLarge)
                }
            }
            .navigationBarHidden(true)
            .onAppear {
                withAnimation(.easeOut(duration: 0.8)) {
                    animateContent = true
                }
            }
            // Sheets
            .sheet(isPresented: $showHabitDetail) {
                if let habit = viewModel.currentHabit {
                    HabitDetailView(habit: habit)
                }
            }
            .sheet(isPresented: $viewModel.showMoodPicker) {
                MoodPickerView()
            }
            .sheet(isPresented: $showMoodHistory) {
                MoodHistoryView()
            }
            .sheet(isPresented: $showStreakView) {
                StreakView()
            }
            .sheet(isPresented: $viewModel.showCompletionView) {
                CompleteHabitView()
            }
        }
        .navigationViewStyle(.stack) 
    }
    
    // MARK: - Subviews
    
    private var headerSection: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(getGreeting())
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.secondary)
                
                Text("Ready to Bloom?")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
            }
            Spacer()
            
            // Profile / Settings placeholder or Date
            Text(Date().formatted(.dateTime.day().month()))
                .font(.headline)
                .padding(8)
                .background(.ultraThinMaterial)
                .clipShape(Capsule())
        }
    }
    
    private var completedStateView: some View {
        GlassyCard {
            HStack(spacing: 16) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 40))
                    .foregroundColor(Constants.Colors.success)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Habit Completed!")
                        .font(.headline)
                    Text("You're building momentum.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                Spacer()
            }
        }
    }
    
    private var emptyStateView: some View {
        GlassyCard {
            VStack(spacing: 16) {
                Image(systemName: "plus.circle")
                    .font(.system(size: 50))
                    .foregroundColor(Constants.Colors.softMint)
                
                Text("No Habit Yet")
                    .font(.headline)
                
                Text("Start small. Choose one habit to focus on.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding()
        }
    }
    
    // MARK: - Helpers
    private func getGreeting() -> String {
        let hour = Calendar.current.component(.hour, from: Date())
        
        switch hour {
        case 5..<12: return "Good Morning"
        case 12..<17: return "Good Afternoon"
        case 17..<21: return "Good Evening"
        default: return "Good Night"
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
            .environmentObject(HabitViewModel())
    }
}