//
//  OnboardingView.swift
//  TravelAldente
//

import SwiftUI

struct OnboardingView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @State private var currentPage = 0
    
    let pages: [OnboardingPage] = [
        OnboardingPage(
            icon: "map.fill",
            title: "Plan Your Journey",
            description: "Create detailed itineraries with destinations, dates, and activities. Get smart suggestions for local attractions.",
            accentColor: Color(hex: "#A93DF7")
        ),
        OnboardingPage(
            icon: "map",
            title: "Navigate Anywhere",
            description: "Explore with offline maps and unique navigation cues. Never lose your way, even without connectivity.",
            accentColor: Color(hex: "#9EE806")
        ),
        OnboardingPage(
            icon: "dollarsign.circle.fill",
            title: "Track Expenses",
            description: "Manage your travel budget in real-time with categorized expense tracking and budget monitoring.",
            accentColor: Color(hex: "#A93DF7")
        ),
        OnboardingPage(
            icon: "photo.on.rectangle.angled",
            title: "Log Memories",
            description: "Keep a visual diary of your adventures with photos, notes, and ratings. Share your experiences!",
            accentColor: Color(hex: "#9EE806")
        )
    ]
    
    var body: some View {
        ZStack {
            Color(hex: "#190127")
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Page indicator
                HStack(spacing: 8) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        Circle()
                            .fill(currentPage == index ? Color(hex: "#A93DF7") : Color.white.opacity(0.3))
                            .frame(width: 8, height: 8)
                    }
                }
                .padding(.top, 50)
                
                TabView(selection: $currentPage) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        OnboardingPageView(page: pages[index])
                            .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                
                // Action buttons
                VStack(spacing: 16) {
                    if currentPage == pages.count - 1 {
                        Button(action: {
                            hasCompletedOnboarding = true
                        }) {
                            Text("Get Started")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(Color(hex: "#A93DF7"))
                                .cornerRadius(16)
                        }
                    } else {
                        Button(action: {
                            withAnimation {
                                currentPage += 1
                            }
                        }) {
                            Text("Continue")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(Color(hex: "#A93DF7"))
                                .cornerRadius(16)
                        }
                        
                        Button(action: {
                            hasCompletedOnboarding = true
                        }) {
                            Text("Skip")
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundColor(Color.white.opacity(0.6))
                        }
                    }
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 50)
            }
        }
    }
}

struct OnboardingPage {
    let icon: String
    let title: String
    let description: String
    let accentColor: Color
}

struct OnboardingPageView: View {
    let page: OnboardingPage
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            Image(systemName: page.icon)
                .font(.system(size: 100))
                .foregroundColor(page.accentColor)
                .padding(.bottom, 20)
            
            Text(page.title)
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
            
            Text(page.description)
                .font(.system(size: 18, weight: .regular, design: .rounded))
                .foregroundColor(.white.opacity(0.8))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Spacer()
        }
    }
}

#Preview {
    OnboardingView()
}

