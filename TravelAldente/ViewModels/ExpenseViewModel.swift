//
//  ExpenseViewModel.swift
//  TravelAldente
//

import Foundation
import Combine

class ExpenseViewModel: ObservableObject {
    @Published var trip: Trip
    
    var onUpdate: ((Trip) -> Void)?
    
    init(trip: Trip) {
        self.trip = trip
    }
    
    func addExpense(_ expense: Expense) {
        trip.expenses.append(expense)
        onUpdate?(trip)
    }
    
    func updateExpense(_ expense: Expense) {
        if let index = trip.expenses.firstIndex(where: { $0.id == expense.id }) {
            trip.expenses[index] = expense
            onUpdate?(trip)
        }
    }
    
    func deleteExpense(_ expense: Expense) {
        trip.expenses.removeAll { $0.id == expense.id }
        onUpdate?(trip)
    }
    
    var totalExpenses: Double {
        trip.totalExpenses
    }
    
    var remainingBudget: Double {
        trip.remainingBudget
    }
    
    func expensesByCategory() -> [ExpenseCategory: Double] {
        var result: [ExpenseCategory: Double] = [:]
        for expense in trip.expenses {
            result[expense.category, default: 0] += expense.amount
        }
        return result
    }
    
    func expensesForCategory(_ category: ExpenseCategory) -> [Expense] {
        trip.expenses.filter { $0.category == category }
    }
}

