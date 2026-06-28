//
//  BudgetViewModel.swift
//  college-student-assistant
//
//  Created by Mohd Nafishuddin on 28/06/26.
//

import SwiftUI
import Observation

@Observable
final class BudgetViewModel {
    
    // MARK: - Budget Data
    var monthlyBudget: Double = 6000
    var amountSpent: Double = 4680
    
    var remaining: Double {
        monthlyBudget - amountSpent
    }
    
    var spentPercentage: Double {
        min(amountSpent / monthlyBudget, 1.0)
    }
    
    var averagePerDay: Double {
        let daysPassed = 22.0 // hardcoded: day 22 of month
        return amountSpent / daysPassed
    }
    
    var daysLeftInMonth: Int {
        let totalDays = 30.0
        let daysPassed = 22.0
        return Int(totalDays - daysPassed)
    }
    
    var projectedOverspend: Double {
        let projectedTotal = averagePerDay * 30
        return max(projectedTotal - monthlyBudget, 0)
    }
    
    var isOnTrack: Bool {
        projectedOverspend == 0
    }
    
    // MARK: - AI Advice (hardcoded for now, Claude API in Step 3)
    var aiAdvice: String {
        if isOnTrack {
            return "You're on track! Keep it up and you'll finish the month with ₹\(Int(remaining)) to spare."
        } else {
            let reduceBy = Int(averagePerDay - (monthlyBudget / 30))
            return "At this pace, your budget runs out \(daysEarlyFinish) days early. Reduce food delivery by ₹\(reduceBy)/day."
        }
    }
    
    var daysEarlyFinish: Int {
        guard projectedOverspend > 0 else { return 0 }
        return Int(projectedOverspend / averagePerDay)
    }
    
    // MARK: - Recent Transactions (hardcoded for now)
    var recentTransactions: [Transaction] = [
        Transaction(title: "Swiggy Food", subtitle: "Dinner · Today", amount: 189, type: .order),
        Transaction(title: "Instamart", subtitle: "Groceries · Yesterday", amount: 487, type: .grocery),
        Transaction(title: "Swiggy Food", subtitle: "Lunch · Yesterday", amount: 134, type: .order),
        Transaction(title: "Instamart", subtitle: "Snacks · 2 days ago", amount: 95, type: .grocery),
    ]
}

// MARK: - Models

struct Transaction: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let amount: Double
    let type: TransactionType
}

enum TransactionType {
    case order, grocery
    
    var icon: String {
        switch self {
        case .order: return "bag.fill"
        case .grocery: return "cart.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .order: return .orange
        case .grocery: return .green
        }
    }
}
