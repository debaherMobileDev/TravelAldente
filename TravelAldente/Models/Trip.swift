//
//  Trip.swift
//  TravelAldente
//

import Foundation

struct Trip: Identifiable, Codable, Equatable {
    var id: UUID
    var name: String
    var startDate: Date
    var endDate: Date
    var destinations: [Destination]
    var expenses: [Expense]
    var activities: [Activity]
    var imageData: Data?
    var notes: String
    var budget: Double
    
    init(id: UUID = UUID(), 
         name: String, 
         startDate: Date, 
         endDate: Date, 
         destinations: [Destination] = [], 
         expenses: [Expense] = [], 
         activities: [Activity] = [],
         imageData: Data? = nil,
         notes: String = "",
         budget: Double = 0.0) {
        self.id = id
        self.name = name
        self.startDate = startDate
        self.endDate = endDate
        self.destinations = destinations
        self.expenses = expenses
        self.activities = activities
        self.imageData = imageData
        self.notes = notes
        self.budget = budget
    }
    
    var totalExpenses: Double {
        expenses.reduce(0) { $0 + $1.amount }
    }
    
    var remainingBudget: Double {
        budget - totalExpenses
    }
    
    var duration: Int {
        Calendar.current.dateComponents([.day], from: startDate, to: endDate).day ?? 0
    }
}

