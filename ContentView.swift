import SwiftUI

// MARK: - Main View for Swift Playgrounds
struct ContentView: View {
    @StateObject private var habitViewModel = HabitViewModel()
    
    var body: some View {
        Group {
            if habitViewModel.isOnboardingComplete {
                HomeView()
            } else {
                OnboardingContainerView()
            }
        }
        .environmentObject(habitViewModel)
        .animation(.easeInOut(duration: 0.3), value: habitViewModel.isOnboardingComplete)
        .animation(.easeInOut(duration: 0.3), value: habitViewModel.hasHabit)
        .preferredColorScheme(.light)
    }
}

// MARK: - Preview
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}