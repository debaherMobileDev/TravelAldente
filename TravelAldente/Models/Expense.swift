//
//  Expense.swift
//  TravelAldente
//

import Foundation

enum ExpenseCategory: String, Codable, CaseIterable {
    case food = "Food & Dining"
    case transport = "Transportation"
    case accommodation = "Accommodation"
    case entertainment = "Entertainment"
    case shopping = "Shopping"
    case other = "Other"
    
    var icon: String {
        switch self {
        case .food: return "fork.knife"
        case .transport: return "car.fill"
        case .accommodation: return "bed.double.fill"
        case .entertainment: return "theatermasks.fill"
        case .shopping: return "bag.fill"
        case .other: return "ellipsis.circle.fill"
        }
    }
}

struct Expense: Identifiable, Codable, Equatable {
    var id: UUID
    var title: String
    var amount: Double
    var category: ExpenseCategory
    var date: Date
    var notes: String
    var currency: String
    
    init(id: UUID = UUID(),
         title: String,
         amount: Double,
         category: ExpenseCategory,
         date: Date = Date(),
         notes: String = "",
         currency: String = "USD") {
        self.id = id
        self.title = title
        self.amount = amount
        self.category = category
        self.date = date
        self.notes = notes
        self.currency = currency
    }
}

