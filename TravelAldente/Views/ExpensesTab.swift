//
//  ExpensesTab.swift
//  TravelAldente
//

import SwiftUI

struct ExpensesTab: View {
    @Binding var trip: Trip
    @ObservedObject var viewModel: TripViewModel
    @Binding var showingAddExpense: Bool
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Summary
                VStack(spacing: 16) {
                    HStack {
                        Text("Total Expenses")
                            .font(.system(size: 16, weight: .regular, design: .rounded))
                            .foregroundColor(.white.opacity(0.7))
                        
                        Spacer()
                        
                        Text("$\(Int(trip.totalExpenses))")
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                    }
                    
                    if trip.budget > 0 {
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
                .padding()
                .background(Color.white.opacity(0.1))
                .cornerRadius(12)
                
                // Add button
                HStack {
                    Text("Expenses")
                        .font(.system(size: 20, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Button(action: {
                        showingAddExpense = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 24))
                            .foregroundColor(.appPrimary)
                    }
                }
                
                // Expenses list
                if trip.expenses.isEmpty {
                    Text("No expenses tracked yet")
                        .font(.system(size: 14, design: .rounded))
                        .foregroundColor(.white.opacity(0.5))
                        .padding()
                } else {
                    ForEach(trip.expenses.sorted(by: { $0.date > $1.date })) { expense in
                        ExpenseRow(expense: expense)
                    }
                }
                
                // Category breakdown
                if !trip.expenses.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("By Category")
                            .font(.system(size: 20, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                        
                        ForEach(ExpenseCategory.allCases, id: \.self) { category in
                            let total = trip.expenses.filter { $0.category == category }.reduce(0) { $0 + $1.amount }
                            if total > 0 {
                                HStack {
                                    Image(systemName: category.icon)
                                        .foregroundColor(.appPrimary)
                                        .frame(width: 24)
                                    
                                    Text(category.rawValue)
                                        .font(.system(size: 14, design: .rounded))
                                        .foregroundColor(.white)
                                    
                                    Spacer()
                                    
                                    Text("$\(Int(total))")
                                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                                        .foregroundColor(.white)
                                }
                                .padding()
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(12)
                            }
                        }
                    }
                }
            }
            .padding()
        }
    }
}

struct ExpenseRow: View {
    let expense: Expense
    
    var body: some View {
        HStack {
            Image(systemName: expense.category.icon)
                .font(.system(size: 20))
                .foregroundColor(.appPrimary)
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(expense.title)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                
                Text(expense.category.rawValue)
                    .font(.system(size: 12, design: .rounded))
                    .foregroundColor(.white.opacity(0.6))
                
                Text(expense.date, formatter: dateFormatter)
                    .font(.system(size: 12, design: .rounded))
                    .foregroundColor(.white.opacity(0.5))
            }
            
            Spacer()
            
            Text("$\(String(format: "%.2f", expense.amount))")
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundColor(.white)
        }
        .padding()
        .background(Color.white.opacity(0.1))
        .cornerRadius(12)
    }
    
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter
    }
}

#Preview {
    ExpensesTab(
        trip: .constant(Trip(name: "Test", startDate: Date(), endDate: Date())),
        viewModel: TripViewModel(),
        showingAddExpense: .constant(false)
    )
}

