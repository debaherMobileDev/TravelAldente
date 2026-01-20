//
//  StorageService.swift
//  TravelAldente
//

import Foundation

class StorageService: ObservableObject {
    static let shared = StorageService()
    
    private let tripsKey = "savedTrips"
    private let userDefaults = UserDefaults.standard
    
    private init() {}
    
    // MARK: - Trip Management
    
    func saveTrips(_ trips: [Trip]) {
        if let encoded = try? JSONEncoder().encode(trips) {
            userDefaults.set(encoded, forKey: tripsKey)
        }
    }
    
    func loadTrips() -> [Trip] {
        guard let data = userDefaults.data(forKey: tripsKey),
              let trips = try? JSONDecoder().decode([Trip].self, from: data) else {
            return []
        }
        return trips
    }
    
    func addTrip(_ trip: Trip) {
        var trips = loadTrips()
        trips.append(trip)
        saveTrips(trips)
    }
    
    func updateTrip(_ trip: Trip) {
        var trips = loadTrips()
        if let index = trips.firstIndex(where: { $0.id == trip.id }) {
            trips[index] = trip
            saveTrips(trips)
        }
    }
    
    func deleteTrip(_ trip: Trip) {
        var trips = loadTrips()
        trips.removeAll { $0.id == trip.id }
        saveTrips(trips)
    }
    
    func deleteAllData() {
        userDefaults.removeObject(forKey: tripsKey)
        userDefaults.removeObject(forKey: "hasCompletedOnboarding")
    }
}

