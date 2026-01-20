//
//  Destination.swift
//  TravelAldente
//

import Foundation

struct Destination: Identifiable, Codable, Equatable {
    var id: UUID
    var name: String
    var location: String
    var plannedActivities: [String]
    var visitDate: Date?
    var notes: String
    var attractions: [String]
    
    init(id: UUID = UUID(),
         name: String,
         location: String,
         plannedActivities: [String] = [],
         visitDate: Date? = nil,
         notes: String = "",
         attractions: [String] = []) {
        self.id = id
        self.name = name
        self.location = location
        self.plannedActivities = plannedActivities
        self.visitDate = visitDate
        self.notes = notes
        self.attractions = attractions
    }
}

