//
//  CreateHabitView.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

/// Third onboarding screen for creating the first habit
struct CreateHabitView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    @Binding var habitName: String
    @Binding var habitWhy: String
    @State private var isKeyboardVisible = false
    @FocusState private var focusedField: Field?
    
    enum Field: Hashable {
        case name
        case why
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: Constants.Dimensions.paddingLarge) {
                Spacer()
                    .frame(height: 20)
                
                // Header
                VStack(spacing: Constants.Dimensions.paddingMedium) {
                    Image(systemName: "pencil.and.outline")
                        .font(.system(size: 60))
                        .foregroundColor(Constants.Colors.primaryGreen)
                    
                    Text("Let's Create Your Habit")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(Constants.Colors.primaryGreen)
                        .multilineTextAlignment(.center)
                    
                    Text("What small, meaningful action would you like to build?")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                
                // Form
                VStack(spacing: Constants.Dimensions.paddingMedium) {
                    // Habit Name Input
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Habit Name")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(Constants.Colors.primaryGreen)
                        
                        TextField("e.g., Morning meditation, Evening walk...", text: $habitName)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .focused($focusedField, equals: .name)
                            .accessibilityLabel("Enter your habit name")
                    }
                    
                    // Why This Habit Input
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Why This Matters to You")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(Constants.Colors.primaryGreen)
                        
                        TextEditor(text: $habitWhy)
                            .frame(height: 100)
                            .padding(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                            .focused($focusedField, equals: .why)
                            .accessibilityLabel("Enter why this habit is meaningful to you")
                        
                        Text("This 'why' will remind you of the deeper purpose behind your commitment.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.leading)
                    }
                }
                .padding(.horizontal)
                
                Spacer()
                
                // Gentle guidance
                Text("Start small and choose something that genuinely resonates with you.")
                    .font(.subheadline)
                    .foregroundColor(Constants.Colors.softGreen)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                Spacer()
                    .frame(height: 20)
            }
        }
        .onTapGesture {
            focusedField = nil
        }
        .onChange(of: focusedField) { _ in
            // Handle keyboard visibility for animation
        }
        .accessibilityElement(children: .contain)
    }
    
    var isFormValid: Bool {
        !habitName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !habitWhy.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}

// MARK: - Previews
struct CreateHabitView_Previews: PreviewProvider {
    @State static private var habitName = ""
    @State static private var habitWhy = ""
    
    static var previews: some View {
        CreateHabitView(habitName: $habitName, habitWhy: $habitWhy)
            .environmentObject(HabitViewModel())
    }
}