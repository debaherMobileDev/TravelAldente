//
//  Activity.swift
//  TravelAldente
//

import Foundation

struct Activity: Identifiable, Codable, Equatable {
    var id: UUID
    var title: String
    var description: String
    var date: Date
    var imageData: Data?
    var location: String
    var rating: Int
    var isFavorite: Bool
    
    init(id: UUID = UUID(),
         title: String,
         description: String,
         date: Date = Date(),
         imageData: Data? = nil,
         location: String = "",
         rating: Int = 0,
         isFavorite: Bool = false) {
        self.id = id
        self.title = title
        self.description = description
        self.date = date
        self.imageData = imageData
        self.location = location
        self.rating = rating
        self.isFavorite = isFavorite
    }
}

