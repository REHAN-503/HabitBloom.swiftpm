//
//  MoodHistoryView.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

/// View for displaying mood history and patterns
struct MoodHistoryView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var selectedTimeRange: TimeRange = .week
    
    enum TimeRange: String, CaseIterable {
        case week = "Week"
        case month = "Month"
        case all = "All Time"
        
        var days: Int? {
            switch self {
            case .week: return 7
            case .month: return 30
            case .all: return nil
            }
        }
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: Constants.Dimensions.paddingLarge) {
                    // Time range selector
                    Picker("Time Range", selection: $selectedTimeRange) {
                        ForEach(TimeRange.allCases, id: \.self) { range in
                            Text(range.rawValue).tag(range)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    .padding(.horizontal)
                    
                    // Mood statistics
                    MoodStatisticsView(moods: filteredMoods)
                        .padding(.horizontal)
                    
                    // Mood timeline
                    if !filteredMoods.isEmpty {
                        VStack(alignment: .leading, spacing: Constants.Dimensions.paddingMedium) {
                            Text("Recent Moods")
                                .font(.headline)
                                .foregroundColor(Constants.Colors.primaryGreen)
                                .padding(.horizontal)
                            
                            ForEach(filteredMoods.prefix(14), id: \.id) { mood in
                                MoodTimelineItem(mood: mood)
                            }
                            .padding(.horizontal)
                        }
                    } else {
                        EmptyMoodState()
                    }
                    
                    // Mood insights
                    if !filteredMoods.isEmpty {
                        MoodInsightsView(moods: filteredMoods)
                            .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
            .navigationBarTitle("Mood History", displayMode: .inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
    }
    
    // MARK: - Computed Properties
    private var filteredMoods: [Mood] {
        let moods = viewModel.getMoodHistory()
        
        guard let days = selectedTimeRange.days else {
            return moods
        }
        
        let cutoffDate = Calendar.current.date(byAdding: .day, value: -days, to: Date())!
        return moods.filter { $0.date >= cutoffDate }
    }
}

// MARK: - Mood Statistics View
struct MoodStatisticsView: View {
    let moods: [Mood]
    
    var body: some View {
        VStack(alignment: .leading, spacing: Constants.Dimensions.paddingMedium) {
            Text("Your Mood Pattern")
                .font(.headline)
                .foregroundColor(Constants.Colors.primaryGreen)
            
            // Mood distribution
            VStack(alignment: .leading, spacing: 8) {
                ForEach(MoodType.allCases, id: \.self) { moodType in
                    let count = moods.filter { $0.mood == moodType }.count
                    let percentage = moods.isEmpty ? 0 : Double(count) / Double(moods.count) * 100
                    
                    if count > 0 {
                        HStack {
                            Text("\(moodType.emoji) \(moodType.rawValue)")
                                .font(.subheadline)
                                .foregroundColor(.primary)
                            
                            Spacer()
                            
                            Text("\(Int(percentage))%")
                                .font(.subheadline)
                                .foregroundColor(Constants.Colors.primaryGreen)
                                .fontWeight(.medium)
                        }
                        
                        // Progress bar
                        GeometryReader { geometry in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(Constants.Colors.primaryGreen.opacity(0.1))
                                    .frame(height: 6)
                                
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(Constants.Colors.primaryGreen)
                                    .frame(width: geometry.size.width * CGFloat(percentage / 100), height: 6)
                            }
                        }
                        .frame(height: 6)
                    }
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                .fill(Constants.Colors.softBackground)
        )
    }
}

// MARK: - Mood Timeline Item
struct MoodTimelineItem: View {
    let mood: Mood
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(mood.mood.emoji)
                        .font(.title3)
                    
                    Text(mood.date.relativeDateString)
                        .font(.subheadline)
                        .foregroundColor(.primary)
                }
                
                Text(mood.mood.rawValue)
                    .font(.headline)
                    .foregroundColor(Constants.Colors.primaryGreen)
                
                if let note = mood.note, !note.isEmpty {
                    Text(note)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
            }
            
            Spacer()
            
            Text(mood.date.formattedTime)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                .fill(Constants.Colors.softBackground)
        )
    }
}

// MARK: - Mood Insights View
struct MoodInsightsView: View {
    let moods: [Mood]
    
    var body: some View {
        VStack(alignment: .leading, spacing: Constants.Dimensions.paddingMedium) {
            Text("Insights")
                .font(.headline)
                .foregroundColor(Constants.Colors.primaryGreen)
            
            // Most common mood
            if let commonMood = getMostCommonMood() {
                InsightCard(
                    title: "Most Common",
                    value: commonMood.emoji + " " + commonMood.rawValue,
                    description: "This is how you've felt most often",
                    color: Constants.Colors.warmOrange
                )
            }
            
            // Recent trend
            let recentTrend = getRecentTrend()
            if !recentTrend.isEmpty {
                InsightCard(
                    title: "Recent Pattern",
                    value: recentTrend,
                    description: "How your mood has been trending",
                    color: Constants.Colors.softGreen
                )
            }
        }
    }
    
    // MARK: - Helper Methods
    private func getMostCommonMood() -> MoodType? {
        let moodCounts = Dictionary(moods.map { ($0.mood, 1) }, uniquingKeysWith: +)
        return moodCounts.max { $0.value < $1.value }?.key
    }
    
    private func getRecentTrend() -> String {
        guard moods.count >= 3 else { return "" }
        
        let recentMoods = moods.prefix(3).map { $0.mood }
        let positiveMoods: [MoodType] = [.amazing, .good]
        let negativeMoods: [MoodType] = [.struggling, .difficult]
        
        let positiveCount = recentMoods.filter { positiveMoods.contains($0) }.count
        let negativeCount = recentMoods.filter { negativeMoods.contains($0) }.count
        
        if positiveCount > negativeCount {
            return "Trending upward 📈"
        } else if negativeCount > positiveCount {
            return "Trending downward 📉"
        } else {
            return "Stable 📊"
        }
    }
}

// MARK: - Insight Card
struct InsightCard: View {
    let title: String
    let value: String
    let description: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(color)
            
            Text(value)
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(.primary)
            
            Text(description)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusMedium)
                .fill(Constants.Colors.softBackground)
        )
    }
}

// MARK: - Empty State
struct EmptyMoodState: View {
    var body: some View {
        VStack(spacing: Constants.Dimensions.paddingMedium) {
            Image(systemName: "chart.bar.doc.horizontal")
                .font(.system(size: 60))
                .foregroundColor(Constants.Colors.primaryGreen.opacity(0.3))
            
            Text("No Mood Data Yet")
                .font(.title)
                .foregroundColor(Constants.Colors.primaryGreen)
            
            Text("Start tracking your daily moods to see patterns and insights over time.")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .padding()
    }
}

// MARK: - Previews
struct MoodHistoryView_Previews: PreviewProvider {
    static var previews: some View {
        MoodHistoryView()
            .environmentObject(HabitViewModel())
    }
}