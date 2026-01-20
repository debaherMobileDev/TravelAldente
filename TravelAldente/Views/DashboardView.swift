//
//  DashboardView.swift
//  TravelAldente
//

import SwiftUI

struct DashboardView: View {
    @StateObject private var viewModel = TripViewModel()
    @State private var showingAddTrip = false
    @State private var selectedTrip: Trip?
    @State private var showingSettings = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Header
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("TravelAldente")
                                    .font(.system(size: 32, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                
                                Text("Your travel companion")
                                    .font(.system(size: 16, weight: .regular, design: .rounded))
                                    .foregroundColor(.white.opacity(0.6))
                            }
                            
                            Spacer()
                            
                            Button(action: {
                                showingSettings = true
                            }) {
                                Image(systemName: "gear")
                                    .font(.system(size: 24))
                                    .foregroundColor(.white)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 20)
                        
                        // Current Trips
                        if !viewModel.currentTrips.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Current Trips")
                                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white)
                                    .padding(.horizontal)
                                
                                ForEach(viewModel.currentTrips) { trip in
                                    TripCard(trip: trip)
                                        .onTapGesture {
                                            selectedTrip = trip
                                        }
                                }
                            }
                        }
                        
                        // Upcoming Trips
                        if !viewModel.upcomingTrips.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Upcoming Trips")
                                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white)
                                    .padding(.horizontal)
                                
                                ForEach(viewModel.upcomingTrips) { trip in
                                    TripCard(trip: trip)
                                        .onTapGesture {
                                            selectedTrip = trip
                                        }
                                }
                            }
                        }
                        
                        // Past Trips
                        if !viewModel.pastTrips.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Past Trips")
                                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white)
                                    .padding(.horizontal)
                                
                                ForEach(viewModel.pastTrips) { trip in
                                    TripCard(trip: trip)
                                        .onTapGesture {
                                            selectedTrip = trip
                                        }
                                }
                            }
                        }
                        
                        // Empty state
                        if viewModel.trips.isEmpty {
                            VStack(spacing: 20) {
                                Image(systemName: "airplane.departure")
                                    .font(.system(size: 80))
                                    .foregroundColor(.appPrimary.opacity(0.5))
                                
                                Text("No trips yet")
                                    .font(.system(size: 24, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white)
                                
                                Text("Start planning your next adventure!")
                                    .font(.system(size: 16, weight: .regular, design: .rounded))
                                    .foregroundColor(.white.opacity(0.6))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.top, 100)
                        }
                    }
                    .padding(.bottom, 100)
                }
                
                // Floating Add Button
                VStack {
                    Spacer()
                    
                    HStack {
                        Spacer()
                        
                        Button(action: {
                            showingAddTrip = true
                        }) {
                            Image(systemName: "plus")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(.white)
                                .frame(width: 60, height: 60)
                                .background(Color.appPrimary)
                                .clipShape(Circle())
                                .shadow(color: Color.appPrimary.opacity(0.4), radius: 10, x: 0, y: 5)
                        }
                        .padding(.trailing, 24)
                        .padding(.bottom, 24)
                    }
                }
            }
            .sheet(isPresented: $showingAddTrip) {
                AddTripView(viewModel: viewModel)
            }
            .sheet(item: $selectedTrip) { trip in
                TripDetailView(trip: trip, viewModel: viewModel)
            }
            .sheet(isPresented: $showingSettings) {
                SettingsView()
            }
            .navigationBarHidden(true)
        }
        .navigationViewStyle(.stack)
    }
}

struct TripCard: View {
    let trip: Trip
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(trip.name)
                        .font(.system(size: 20, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                    
                    Text("\(trip.startDate, formatter: dateFormatter) - \(trip.endDate, formatter: dateFormatter)")
                        .font(.system(size: 14, weight: .regular, design: .rounded))
                        .foregroundColor(.white.opacity(0.7))
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.white.opacity(0.5))
            }
            
            if !trip.destinations.isEmpty {
                HStack(spacing: 8) {
                    Image(systemName: "mappin.and.ellipse")
                        .font(.system(size: 14))
                        .foregroundColor(.appAccent)
                    
                    Text("\(trip.destinations.count) destination\(trip.destinations.count == 1 ? "" : "s")")
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundColor(.appAccent)
                }
            }
            
            // Budget progress
            if trip.budget > 0 {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Budget")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.7))
                        
                        Spacer()
                        
                        Text("$\(Int(trip.totalExpenses)) / $\(Int(trip.budget))")
                            .font(.system(size: 14, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                    }
                    
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color.white.opacity(0.2))
                                .frame(height: 8)
                            
                            RoundedRectangle(cornerRadius: 4)
                                .fill(trip.remainingBudget >= 0 ? Color.appAccent : Color.red)
                                .frame(width: min(geometry.size.width * CGFloat(trip.totalExpenses / trip.budget), geometry.size.width), height: 8)
                        }
                    }
                    .frame(height: 8)
                }
            }
        }
        .padding(20)
        .background(Color.white.opacity(0.1))
        .cornerRadius(16)
        .padding(.horizontal)
    }
    
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter
    }
}

#Preview {
    DashboardView()
}

