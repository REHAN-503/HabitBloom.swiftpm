//
//  NotificationService.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import Foundation
import UserNotifications

/// Service for handling local notifications
class NotificationService: ObservableObject {
    
    // MARK: - Private Properties
    private let notificationCenter = UNUserNotificationCenter.current()
    
    // MARK: - Initialization
    init() {
        requestNotificationPermission()
    }
    
    // MARK: - Permission Management
    private func requestNotificationPermission() {
        notificationCenter.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if granted {
                print("Notification permission granted")
            } else {
                print("Notification permission denied: \(error?.localizedDescription ?? "Unknown error")")
            }
        }
    }
    
    // MARK: - Notification Scheduling
    func scheduleDailyReminder(at hour: Int = Constants.Timing.notificationHour) {
        // Cancel existing notifications first
        cancelAllNotifications()
        
        // Create notification content
        let content = UNMutableNotificationContent()
        content.title = "HabitBloom Reminder"
        content.body = Constants.Messages.dailyReminder
        content.sound = .default
        content.badge = 1
        
        // Create date components for daily trigger
        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = 0
        
        // Create trigger
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        
        // Create request
        let request = UNNotificationRequest(
            identifier: "dailyHabitReminder",
            content: content,
            trigger: trigger
        )
        
        // Schedule notification
        notificationCenter.add(request) { error in
            if let error = error {
                print("Error scheduling notification: \(error.localizedDescription)")
            } else {
                print("Daily reminder scheduled for \(hour):00")
            }
        }
    }
    
    func scheduleMorningReminder() {
        // Create notification content
        let content = UNMutableNotificationContent()
        content.title = "Good Morning! 🌅"
        content.body = Constants.Messages.morningReminder
        content.sound = .default
        
        // Create date components for morning trigger (8 AM)
        var dateComponents = DateComponents()
        dateComponents.hour = 8
        dateComponents.minute = 0
        
        // Create trigger
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        
        // Create request
        let request = UNNotificationRequest(
            identifier: "morningHabitReminder",
            content: content,
            trigger: trigger
        )
        
        // Schedule notification
        notificationCenter.add(request) { error in
            if let error = error {
                print("Error scheduling morning notification: \(error.localizedDescription)")
            } else {
                print("Morning reminder scheduled for 8:00 AM")
            }
        }
    }
    
    // MARK: - Notification Management
    func cancelAllNotifications() {
        notificationCenter.removeAllPendingNotificationRequests()
        notificationCenter.removeAllDeliveredNotifications()
    }
    
    func cancelNotification(withIdentifier identifier: String) {
        notificationCenter.removePendingNotificationRequests(withIdentifiers: [identifier])
        notificationCenter.removeDeliveredNotifications(withIdentifiers: [identifier])
    }
    
    // MARK: - Immediate Notifications
    func sendCompletionNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Wonderful job! 🌟"
        content.body = Constants.Messages.completionSuccess
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        let request = UNNotificationRequest(
            identifier: "habitCompletion",
            content: content,
            trigger: trigger
        )
        
        notificationCenter.add(request) { error in
            if let error = error {
                print("Error sending completion notification: \(error.localizedDescription)")
            }
        }
    }
    
    func sendStreakEncouragementNotification(streakDays: Int) {
        let content = UNMutableNotificationContent()
        content.title = "Incredible Progress! 🌱"
        content.body = "You've maintained your habit for \(streakDays) days straight! Your consistency is inspiring."
        content.sound = .default
        content.badge = NSNumber(value: streakDays)
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 2, repeats: false)
        let request = UNNotificationRequest(
            identifier: "streakEncouragement",
            content: content,
            trigger: trigger
        )
        
        notificationCenter.add(request) { error in
            if let error = error {
                print("Error sending streak notification: \(error.localizedDescription)")
            }
        }
    }
    
    // MARK: - Notification Status
    func checkNotificationStatus(completion: @escaping (Bool) -> Void) {
        notificationCenter.getNotificationSettings { settings in
            let status = settings.authorizationStatus
            DispatchQueue.main.async {
                completion(status == .authorized)
            }
        }
    }
    
    func areNotificationsEnabled() async -> Bool {
        let settings = await notificationCenter.notificationSettings()
        return settings.authorizationStatus == .authorized
    }
    
    // MARK: - Convenience Methods
    func setupDefaultNotifications() {
        scheduleDailyReminder()
        scheduleMorningReminder()
    }
    
    func removeHabitNotifications() {
        cancelNotification(withIdentifier: "dailyHabitReminder")
        cancelNotification(withIdentifier: "morningHabitReminder")
    }
}