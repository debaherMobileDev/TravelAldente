//
//  TripDetailView.swift
//  TravelAldente
//

import SwiftUI

struct TripDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @State var trip: Trip
    @ObservedObject var viewModel: TripViewModel
    
    @State private var selectedTab = 0
    @State private var showingAddDestination = false
    @State private var showingAddExpense = false
    @State private var showingAddActivity = false
    @State private var showingDeleteAlert = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(trip.name)
                                    .font(.system(size: 28, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                
                                Text("\(trip.startDate, formatter: dateFormatter) - \(trip.endDate, formatter: dateFormatter)")
                                    .font(.system(size: 14, weight: .regular, design: .rounded))
                                    .foregroundColor(.white.opacity(0.7))
                            }
                            
                            Spacer()
                        }
                        
                        // Stats
                        HStack(spacing: 20) {
                            StatItem(icon: "mappin.circle.fill", value: "\(trip.destinations.count)", label: "Destinations", color: .appAccent)
                            StatItem(icon: "dollarsign.circle.fill", value: "$\(Int(trip.totalExpenses))", label: "Spent", color: .appPrimary)
                            StatItem(icon: "photo.fill", value: "\(trip.activities.count)", label: "Activities", color: .appAccent)
                        }
                    }
                    .padding()
                    .background(Color.white.opacity(0.05))
                    
                    // Tab Selector
                    Picker("", selection: $selectedTab) {
                        Text("Overview").tag(0)
                        Text("Expenses").tag(1)
                        Text("Activities").tag(2)
                    }
                    .pickerStyle(.segmented)
                    .padding()
                    .colorScheme(.dark)
                    
                    // Content
                    TabView(selection: $selectedTab) {
                        OverviewTab(trip: $trip, viewModel: viewModel, showingAddDestination: $showingAddDestination)
                            .tag(0)
                        
                        ExpensesTab(trip: $trip, viewModel: viewModel, showingAddExpense: $showingAddExpense)
                            .tag(1)
                        
                        ActivitiesTab(trip: $trip, viewModel: viewModel, showingAddActivity: $showingAddActivity)
                            .tag(2)
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(content: {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Close") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Menu {
                        Button(role: .destructive, action: {
                            showingDeleteAlert = true
                        }) {
                            Label("Delete Trip", systemImage: "trash")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .foregroundColor(.white)
                    }
                }
            })
            .sheet(isPresented: $showingAddDestination) {
                AddDestinationView(trip: $trip, viewModel: viewModel)
            }
            .sheet(isPresented: $showingAddExpense) {
                AddExpenseView(trip: $trip, viewModel: viewModel)
            }
            .sheet(isPresented: $showingAddActivity) {
                AddActivityView(trip: $trip, viewModel: viewModel)
            }
            .alert("Delete Trip", isPresented: $showingDeleteAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    viewModel.deleteTrip(trip)
                    dismiss()
                }
            } message: {
                Text("Are you sure you want to delete this trip? This action cannot be undone.")
            }
        }
    }
    
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter
    }
}

struct StatItem: View {
    let icon: String
    let value: String
    let label: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
            
            Text(value)
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundColor(.white)
            
            Text(label)
                .font(.system(size: 12, weight: .regular, design: .rounded))
                .foregroundColor(.white.opacity(0.6))
        }
        .frame(maxWidth: .infinity)
    }
}

struct OverviewTab: View {
    @Binding var trip: Trip
    @ObservedObject var viewModel: TripViewModel
    @Binding var showingAddDestination: Bool
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Budget Overview
                if trip.budget > 0 {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Budget Overview")
                            .font(.system(size: 20, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                        
                        VStack(spacing: 16) {
                            HStack {
                                Text("Total Budget")
                                    .foregroundColor(.white.opacity(0.7))
                                Spacer()
                                Text("$\(Int(trip.budget))")
                                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white)
                            }
                            
                            HStack {
                                Text("Spent")
                                    .foregroundColor(.white.opacity(0.7))
                                Spacer()
                                Text("$\(Int(trip.totalExpenses))")
                                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                                    .foregroundColor(.appPrimary)
                            }
                            
                            HStack {
                                Text("Remaining")
                                    .foregroundColor(.white.opacity(0.7))
                                Spacer()
                                Text("$\(Int(trip.remainingBudget))")
                                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                                    .foregroundColor(trip.remainingBudget >= 0 ? .appAccent : .red)
                            }
                        }
                        .padding()
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(12)
                    }
                }
                
                // Destinations
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Destinations")
                            .font(.system(size: 20, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Button(action: {
                            showingAddDestination = true
                        }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.appPrimary)
                        }
                    }
                    
                    if trip.destinations.isEmpty {
                        Text("No destinations added yet")
                            .font(.system(size: 14, design: .rounded))
                            .foregroundColor(.white.opacity(0.5))
                            .padding()
                    } else {
                        ForEach(trip.destinations) { destination in
                            DestinationCard(destination: destination)
                        }
                    }
                }
                
                // Notes
                if !trip.notes.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Notes")
                            .font(.system(size: 20, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                        
                        Text(trip.notes)
                            .font(.system(size: 14, design: .rounded))
                            .foregroundColor(.white.opacity(0.8))
                            .padding()
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(12)
                    }
                }
            }
            .padding()
        }
    }
}

struct DestinationCard: View {
    let destination: Destination
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(destination.name)
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundColor(.white)
            
            HStack {
                Image(systemName: "mappin.circle")
                    .foregroundColor(.appAccent)
                Text(destination.location)
                    .font(.system(size: 14, design: .rounded))
                    .foregroundColor(.white.opacity(0.7))
            }
            
            if !destination.attractions.isEmpty {
                VStack(alignment: .leading, spacing: 4) {
                    ForEach(destination.attractions.prefix(3), id: \.self) { attraction in
                        HStack {
                            Image(systemName: "star.fill")
                                .font(.system(size: 10))
                                .foregroundColor(.appPrimary)
                            Text(attraction)
                                .font(.system(size: 12, design: .rounded))
                                .foregroundColor(.white.opacity(0.6))
                        }
                    }
                }
            }
        }
        .padding()
        .background(Color.white.opacity(0.1))
        .cornerRadius(12)
    }
}

#Preview {
    TripDetailView(
        trip: Trip(name: "Paris Adventure", startDate: Date(), endDate: Date().addingTimeInterval(86400 * 7)),
        viewModel: TripViewModel()
    )
}

