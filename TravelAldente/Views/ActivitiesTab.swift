//
//  ActivitiesTab.swift
//  TravelAldente
//

import SwiftUI

struct ActivitiesTab: View {
    @Binding var trip: Trip
    @ObservedObject var viewModel: TripViewModel
    @Binding var showingAddActivity: Bool
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Add button
                HStack {
                    Text("Activity Log")
                        .font(.system(size: 20, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Button(action: {
                        showingAddActivity = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 24))
                            .foregroundColor(.appPrimary)
                    }
                }
                
                // Activities list
                if trip.activities.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "photo.on.rectangle.angled")
                            .font(.system(size: 60))
                            .foregroundColor(.white.opacity(0.3))
                        
                        Text("No activities logged yet")
                            .font(.system(size: 14, design: .rounded))
                            .foregroundColor(.white.opacity(0.5))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(40)
                } else {
                    ForEach(trip.activities.sorted(by: { $0.date > $1.date })) { activity in
                        ActivityCard(activity: activity, trip: $trip, viewModel: viewModel)
                    }
                }
            }
            .padding()
        }
    }
}

struct ActivityCard: View {
    let activity: Activity
    @Binding var trip: Trip
    @ObservedObject var viewModel: TripViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(activity.title)
                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                    
                    Text(activity.date, formatter: dateFormatter)
                        .font(.system(size: 12, design: .rounded))
                        .foregroundColor(.white.opacity(0.6))
                }
                
                Spacer()
                
                Button(action: {
                    toggleFavorite()
                }) {
                    Image(systemName: activity.isFavorite ? "heart.fill" : "heart")
                        .font(.system(size: 20))
                        .foregroundColor(activity.isFavorite ? .red : .white.opacity(0.5))
                }
            }
            
            if !activity.location.isEmpty {
                HStack {
                    Image(systemName: "mappin.circle")
                        .foregroundColor(.appAccent)
                    Text(activity.location)
                        .font(.system(size: 14, design: .rounded))
                        .foregroundColor(.white.opacity(0.7))
                }
            }
            
            Text(activity.description)
                .font(.system(size: 14, design: .rounded))
                .foregroundColor(.white.opacity(0.8))
            
            if activity.rating > 0 {
                HStack(spacing: 4) {
                    ForEach(0..<5) { index in
                        Image(systemName: index < activity.rating ? "star.fill" : "star")
                            .font(.system(size: 14))
                            .foregroundColor(index < activity.rating ? .appAccent : .white.opacity(0.3))
                    }
                }
            }
        }
        .padding()
        .background(Color.white.opacity(0.1))
        .cornerRadius(12)
    }
    
    private func toggleFavorite() {
        if let index = trip.activities.firstIndex(where: { $0.id == activity.id }) {
            trip.activities[index].isFavorite.toggle()
            viewModel.updateTrip(trip)
        }
    }
    
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter
    }
}

#Preview {
    ActivitiesTab(
        trip: .constant(Trip(name: "Test", startDate: Date(), endDate: Date())),
        viewModel: TripViewModel(),
        showingAddActivity: .constant(false)
    )
}

