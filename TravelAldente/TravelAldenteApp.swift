//
//  TravelAldenteApp.swift
//  TravelAldente
//
//  Created by Simon Bakhanets on 20.01.2026.
//

import SwiftUI

@main
struct TravelAldenteApp: App {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    
    var body: some Scene {
        WindowGroup {
            if hasCompletedOnboarding {
                DashboardView()
            } else {
                OnboardingView()
            }
        }
    }
}
