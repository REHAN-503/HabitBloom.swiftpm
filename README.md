# HabitBloom - Swift Student Challenge

A gentle, offline habit-building companion for students focused on mental health, consistency, and kindness over productivity pressure.

## 🌟 Features

### Core Functionality
- **Gentle Onboarding**: 4-screen swipe-based onboarding with smooth animations
- **Habit Tracking**: Create meaningful habits with personal "why" statements
- **Streak Management**: Kind streak tracking with one grace day policy
- **Mood Tracking**: Daily mood logging with insights and patterns
- **Progress Visualization**: Beautiful plant growth metaphor for habit progress
- **Local Storage**: Complete offline functionality with AppStorage
- **Notifications**: Gentle daily reminders (local only)

### Emotional Design Philosophy
- **No shaming**: Kind language when streaks break
- **Encouragement focused**: Positive reinforcement over pressure
- **Student-centered**: Designed specifically for student mental health
- **Calm interface**: Soft colors, smooth animations, thoughtful interactions

## 📱 How to Run

### Swift Playgrounds (Recommended)
1. Open Swift Playgrounds app on iPad or Mac
2. Select "Create New Playground" → "App"
3. Replace the default files with the contents of this project
4. The app structure is organized as follows:

```
HabitBloom.playgroundbook/
├── ContentView.swift
├── Models/
│   ├── Habit.swift
│   ├── Mood.swift
│   └── Streak.swift
├── ViewModels/
│   └── HabitViewModel.swift
├── Views/
│   ├── Onboarding/
│   │   ├── OnboardingContainerView.swift
│   │   ├── WelcomeView.swift
│   │   ├── WhyHabitsView.swift
│   │   ├── CreateHabitView.swift
│   │   └── ReadyView.swift
│   ├── Home/
│   │   ├── HomeView.swift
│   │   └── HabitCardView.swift
│   ├── Habit/
│   │   ├── HabitDetailView.swift
│   │   └── CompleteHabitView.swift
│   ├── Mood/
│   │   ├── MoodPickerView.swift
│   │   └── MoodHistoryView.swift
│   ├── Progress/
│   │   ├── StreakView.swift
│   │   └── ProgressVisualizationView.swift
│   └── Components/
│       ├── PrimaryButton.swift
│       ├── PageIndicator.swift
│       └── MotivationCard.swift
├── Services/
│   ├── StorageService.swift
│   └── NotificationService.swift
├── Resources/
│   └── motivation_messages.json
├── Utilities/
│   ├── Constants.swift
│   └── Date+Extensions.swift
└── Package.swift
```

### Key Implementation Details

#### Architecture
- **MVVM Pattern**: Clean separation of concerns
- **SwiftUI**: Modern declarative UI framework
- **Local Storage**: AppStorage for persistence
- **No Internet**: Complete offline functionality
- **No Third-Party Libraries**: Pure Swift implementation

#### Animations & Micro-interactions
- Spring-based swipe transitions
- Gentle button press effects
- Progress visualization animations
- Celebration confetti on habit completion
- Smooth page indicator transitions

#### Accessibility
- VoiceOver support
- Dynamic Type support
- Reduce Motion accommodations
- Clear accessibility labels

## 🎯 User Experience Flow

1. **Onboarding**: Gentle 4-screen introduction
   - Welcome screen with floating animation
   - Purpose explanation with slide-in text
   - Habit creation with "why" reflection
   - Summary with encouraging start button

2. **Daily Experience**:
   - Personalized greeting based on time of day
   - Motivational message display
   - Today's habit card with progress
   - One-tap completion with celebration
   - Optional mood check-in

3. **Progress Tracking**:
   - Plant growth visualization
   - Streak milestones and achievements
   - Mood pattern insights
   - Detailed habit history

## 🎨 Design Philosophy

The app embodies:
- **Calm**: Soft color palette, gentle animations
- **Friendly**: Approachable language, encouraging tone
- **Thoughtful**: Considered interactions, emotional intelligence
- **Polished**: Refined details, smooth performance
- **Supportive**: Kind responses to setbacks, positive reinforcement

## 🛠️ Technical Highlights

- **Smooth Gesture Handling**: Custom swipe navigation with velocity physics
- **Data Persistence**: Robust local storage with daily reset logic
- **Notification Management**: Local notifications with permission handling
- **Date Handling**: Comprehensive date extensions for habit tracking
- **Accessibility First**: Built-in support for all user needs

## 📝 Swift Student Challenge Compliance

✅ **Platform**: Swift Playgrounds App  
✅ **Language**: Swift  
✅ **Framework**: SwiftUI  
✅ **Architecture**: Simple MVVM  
✅ **Offline**: No internet access required  
✅ **No Third-Party**: Pure Swift implementation  
✅ **No Accounts**: No sign-in or user accounts  
✅ **No Analytics**: No tracking or data collection  
✅ **Local Storage**: All data stored locally  

## 🌱 Inspiration

This app was created with the understanding that students face unique mental health challenges and need gentle, supportive tools that prioritize well-being over productivity metrics. The design philosophy centers on kindness, consistency, and showing up for yourself one small step at a time.

---
*Created for the Swift Student Challenge 2024*