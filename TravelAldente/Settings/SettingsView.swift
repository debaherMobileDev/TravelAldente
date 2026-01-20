//
//  SettingsView.swift
//  TravelAldente
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = true
    
    @State private var showingDeleteAccountAlert = false
    @State private var showingDeleteDataAlert = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // App Info
                        VStack(spacing: 12) {
                            Image(systemName: "airplane.circle.fill")
                                .font(.system(size: 80))
                                .foregroundColor(.appPrimary)
                            
                            Text("TravelAldente")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                            
                            Text("Version 1.0.0")
                                .font(.system(size: 14, weight: .regular, design: .rounded))
                                .foregroundColor(.white.opacity(0.6))
                        }
                        .padding(.top, 20)
                        
                        // Settings Sections
                        VStack(spacing: 16) {
                            // General
                            VStack(alignment: .leading, spacing: 12) {
                                Text("General")
                                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white.opacity(0.7))
                                    .padding(.horizontal)
                                
                                Button(action: {
                                    hasCompletedOnboarding = false
                                }) {
                                    HStack {
                                        Image(systemName: "arrow.clockwise")
                                            .foregroundColor(.appPrimary)
                                        
                                        Text("Show Onboarding")
                                            .font(.system(size: 16, design: .rounded))
                                            .foregroundColor(.white)
                                        
                                        Spacer()
                                        
                                        Image(systemName: "chevron.right")
                                            .foregroundColor(.white.opacity(0.3))
                                    }
                                    .padding()
                                    .background(Color.white.opacity(0.1))
                                    .cornerRadius(12)
                                }
                                .padding(.horizontal)
                            }
                            
                            // Data & Privacy
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Data & Privacy")
                                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white.opacity(0.7))
                                    .padding(.horizontal)
                                
                                Button(action: {
                                    showingDeleteDataAlert = true
                                }) {
                                    HStack {
                                        Image(systemName: "trash")
                                            .foregroundColor(.red)
                                        
                                        Text("Delete All Data")
                                            .font(.system(size: 16, design: .rounded))
                                            .foregroundColor(.red)
                                        
                                        Spacer()
                                        
                                        Image(systemName: "chevron.right")
                                            .foregroundColor(.white.opacity(0.3))
                                    }
                                    .padding()
                                    .background(Color.white.opacity(0.1))
                                    .cornerRadius(12)
                                }
                                .padding(.horizontal)
                                
                                Button(action: {
                                    showingDeleteAccountAlert = true
                                }) {
                                    HStack {
                                        Image(systemName: "person.crop.circle.badge.minus")
                                            .foregroundColor(.red)
                                        
                                        Text("Delete Account")
                                            .font(.system(size: 16, design: .rounded))
                                            .foregroundColor(.red)
                                        
                                        Spacer()
                                        
                                        Image(systemName: "chevron.right")
                                            .foregroundColor(.white.opacity(0.3))
                                    }
                                    .padding()
                                    .background(Color.white.opacity(0.1))
                                    .cornerRadius(12)
                                }
                                .padding(.horizontal)
                            }
                            
                            // About
                            VStack(alignment: .leading, spacing: 12) {
                                Text("About")
                                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white.opacity(0.7))
                                    .padding(.horizontal)
                                
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("TravelAldente helps you plan, navigate, and enjoy your trips more effectively. Track your expenses, log your activities, and create unforgettable memories.")
                                        .font(.system(size: 14, design: .rounded))
                                        .foregroundColor(.white.opacity(0.8))
                                        .padding()
                                }
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(12)
                                .padding(.horizontal)
                            }
                            
                            // Features
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Features")
                                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white.opacity(0.7))
                                    .padding(.horizontal)
                                
                                VStack(spacing: 12) {
                                    FeatureRow(icon: "map.fill", title: "Trip Planner", color: .appPrimary)
                                    FeatureRow(icon: "map", title: "Navigation Tools", color: .appAccent)
                                    FeatureRow(icon: "dollarsign.circle.fill", title: "Expense Tracker", color: .appPrimary)
                                    FeatureRow(icon: "photo.on.rectangle.angled", title: "Activity Log", color: .appAccent)
                                }
                                .padding(.horizontal)
                            }
                        }
                    }
                    .padding(.bottom, 40)
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(content: {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                }
            })
            .alert("Delete All Data", isPresented: $showingDeleteDataAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    StorageService.shared.deleteAllData()
                    dismiss()
                }
            } message: {
                Text("This will delete all your trips, expenses, and activities. This action cannot be undone.")
            }
            .alert("Delete Account", isPresented: $showingDeleteAccountAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    // Delete all data
                    StorageService.shared.deleteAllData()
                    // Reset onboarding
                    hasCompletedOnboarding = false
                    dismiss()
                }
            } message: {
                Text("This will permanently delete your account and all associated data. This action cannot be undone.")
            }
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
                .frame(width: 30)
            
            Text(title)
                .font(.system(size: 14, design: .rounded))
                .foregroundColor(.white)
            
            Spacer()
        }
        .padding()
        .background(Color.white.opacity(0.1))
        .cornerRadius(12)
    }
}

#Preview {
    SettingsView()
}

