//
//  MoodPickerView.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI
import AudioToolbox

/// View for selecting and logging daily mood
struct MoodPickerView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var selectedMood: MoodType?
    @State private var moodNote = ""
    @State private var showSuccess = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: Constants.Dimensions.paddingLarge) {
                // Header
                VStack(spacing: Constants.Dimensions.paddingMedium) {
                    Image(systemName: "face.smiling.fill")
                        .font(.system(size: 60))
                        .foregroundColor(Constants.Colors.warmOrange)
                    
                    Text("How are you feeling today?")
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                        .foregroundColor(Constants.Colors.primaryGreen)
                        .multilineTextAlignment(.center)
                    
                    Text("Your feelings are valid and important.")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top)
                
                // Mood options grid
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: Constants.Dimensions.paddingMedium), count: 2), spacing: Constants.Dimensions.paddingMedium) {
                    ForEach(MoodType.allCases, id: \.self) { mood in
                        MoodOptionView(
                            mood: mood,
                            isSelected: selectedMood == mood,
                            onTap: {
                                selectedMood = mood
                            }
                        )
                    }
                }
                .padding(.horizontal)
                
                // Note input (optional)
                VStack(alignment: .leading, spacing: 8) {
                    Text("Add a note (optional)")
                        .font(.subheadline)
                        .foregroundColor(Constants.Colors.primaryGreen)
                    
                    TextEditor(text: $moodNote)
                        .frame(height: 80)
                        .padding(8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(
                                    selectedMood != nil ? Constants.Colors.primaryGreen : Color.gray.opacity(0.3),
                                    lineWidth: 1
                                )
                        )
                        .disabled(selectedMood == nil)
                    
                    Text("What's contributing to this feeling?")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                .opacity(selectedMood != nil ? 1 : 0.5)
                
                Spacer()
                
                // Save button
                PrimaryButton(
                    title: "Save Mood",
                    action: saveMood,
                    isEnabled: selectedMood != nil
                )
                .padding(.horizontal)
                .padding(.bottom)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
        .overlay(
            Group {
                if showSuccess {
                    SuccessOverlay(message: "Mood saved successfully!")
                }
            }
        )
    }
    
    // MARK: - Actions
    private func saveMood() {
        guard let mood = selectedMood else { return }
        
        viewModel.saveMood(mood, note: moodNote.isEmpty ? nil : moodNote)
        
        // Show success feedback
        showSuccess = true
        AudioServicesPlaySystemSound(1520) // Light haptic
        
        // Dismiss after delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            presentationMode.wrappedValue.dismiss()
        }
    }
}

// MARK: - Mood Option View
struct MoodOptionView: View {
    let mood: MoodType
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 12) {
                Text(mood.emoji)
                    .font(.system(size: 40))
                
                Text(mood.rawValue)
                    .font(.headline)
                    .foregroundColor(Constants.Colors.primaryGreen)
                
                Text(mood.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                    .fill(isSelected ? Constants.Colors.primaryGreen.opacity(0.1) : Constants.Colors.softBackground)
            )
            .overlay(
                RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                    .stroke(
                        isSelected ? Constants.Colors.primaryGreen : Constants.Colors.primaryGreen.opacity(0.2),
                        lineWidth: isSelected ? 2 : 1
                    )
            )
            .scaleEffect(isSelected ? 1.05 : 1.0)
        }
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}

// MARK: - Success Overlay
struct SuccessOverlay: View {
    let message: String
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.3)
                .ignoresSafeArea()
            
            VStack(spacing: 12) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.white)
                
                Text(message)
                    .font(.headline)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusLarge)
                    .fill(Constants.Colors.success)
            )
        }
    }
}

// MARK: - Previews
struct MoodPickerView_Previews: PreviewProvider {
    static var previews: some View {
        MoodPickerView()
            .environmentObject(HabitViewModel())
    }
}