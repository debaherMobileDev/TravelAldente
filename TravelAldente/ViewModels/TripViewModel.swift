//
//  TripViewModel.swift
//  TravelAldente
//

import Foundation
import Combine

class TripViewModel: ObservableObject {
    @Published var trips: [Trip] = []
    @Published var selectedTrip: Trip?
    
    private let storageService = StorageService.shared
    private let dataService = DataService.shared
    
    init() {
        loadTrips()
    }
    
    func loadTrips() {
        trips = storageService.loadTrips()
    }
    
    func addTrip(_ trip: Trip) {
        trips.append(trip)
        storageService.saveTrips(trips)
    }
    
    func updateTrip(_ trip: Trip) {
        if let index = trips.firstIndex(where: { $0.id == trip.id }) {
            trips[index] = trip
            storageService.saveTrips(trips)
        }
    }
    
    func deleteTrip(_ trip: Trip) {
        trips.removeAll { $0.id == trip.id }
        storageService.saveTrips(trips)
    }
    
    func addDestination(to trip: Trip, destination: Destination) {
        var updatedTrip = trip
        updatedTrip.destinations.append(destination)
        updateTrip(updatedTrip)
    }
    
    func addExpense(to trip: Trip, expense: Expense) {
        var updatedTrip = trip
        updatedTrip.expenses.append(expense)
        updateTrip(updatedTrip)
    }
    
    func addActivity(to trip: Trip, activity: Activity) {
        var updatedTrip = trip
        updatedTrip.activities.append(activity)
        updateTrip(updatedTrip)
    }
    
    func getSuggestedAttractions(for destination: String) -> [String] {
        dataService.getSuggestedAttractions(for: destination)
    }
    
    var upcomingTrips: [Trip] {
        trips.filter { $0.startDate > Date() }.sorted { $0.startDate < $1.startDate }
    }
    
    var currentTrips: [Trip] {
        trips.filter { $0.startDate <= Date() && $0.endDate >= Date() }
    }
    
    var pastTrips: [Trip] {
        trips.filter { $0.endDate < Date() }.sorted { $0.endDate > $1.endDate }
    }
}

