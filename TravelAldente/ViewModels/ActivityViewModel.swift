//
//  ActivityViewModel.swift
//  TravelAldente
//

import Foundation
import Combine

class ActivityViewModel: ObservableObject {
    @Published var trip: Trip
    
    var onUpdate: ((Trip) -> Void)?
    
    init(trip: Trip) {
        self.trip = trip
    }
    
    func addActivity(_ activity: Activity) {
        trip.activities.append(activity)
        onUpdate?(trip)
    }
    
    func updateActivity(_ activity: Activity) {
        if let index = trip.activities.firstIndex(where: { $0.id == activity.id }) {
            trip.activities[index] = activity
            onUpdate?(trip)
        }
    }
    
    func deleteActivity(_ activity: Activity) {
        trip.activities.removeAll { $0.id == activity.id }
        onUpdate?(trip)
    }
    
    func toggleFavorite(_ activity: Activity) {
        if let index = trip.activities.firstIndex(where: { $0.id == activity.id }) {
            trip.activities[index].isFavorite.toggle()
            onUpdate?(trip)
        }
    }
    
    var sortedActivities: [Activity] {
        trip.activities.sorted { $0.date > $1.date }
    }
    
    var favoriteActivities: [Activity] {
        trip.activities.filter { $0.isFavorite }
    }
}

