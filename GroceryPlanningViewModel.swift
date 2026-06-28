//
//  GroceryPlanningViewModel.swift
//  college-student-assistant
//
//  Created by Mohd Nafishuddin on 28/06/26.
//

import SwiftUI
import Observation

// MARK: - Models

struct GroceryItem: Identifiable {
    let id = UUID()
    let name: String
    let quantity: String
    let price: Double
    let emoji: String
    let category: GroceryCategory
}

enum GroceryCategory {
    case grain, dairy, fruit, protein, vegetable, snack
    
    var label: String {
        switch self {
        case .grain: return "Grains"
        case .dairy: return "Dairy"
        case .fruit: return "Fruits"
        case .protein: return "Protein"
        case .vegetable: return "Veggies"
        case .snack: return "Snacks"
        }
    }
    
    var color: Color {
        switch self {
        case .grain: return .yellow
        case .dairy: return .blue
        case .fruit: return .pink
        case .protein: return .orange
        case .vegetable: return .green
        case .snack: return .purple
        }
    }
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
}

// MARK: - ViewModel

@Observable
final class GroceryPlanningViewModel {
    
    var inputText: String = ""
    var messages: [ChatMessage] = []
    var cartItems: [GroceryItem] = []
    var isLoading: Bool = false
    var showCart: Bool = false
    var budget: Double = 0
    
    var cartTotal: Double {
        cartItems.reduce(0) { $0 + $1.price }
    }
    
    var cartSavings: Double {
        max(budget - cartTotal, 0)
    }
    
    // MARK: - Suggestions
    let suggestions = [
        "I have ₹300, need dinner tonight",
        "₹500 groceries for 4 days",
        "Cheapest healthy breakfast items",
        "Weekly groceries under ₹800"
    ]
    
    // MARK: - Submit Query
    
    func submitQuery() {
        guard !inputText.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        
        let userMessage = inputText
        messages.append(ChatMessage(text: userMessage, isUser: true))
        inputText = ""
        isLoading = true
        showCart = false
        
        // Extract budget from message (hardcoded logic for now, Claude API in Step 3)
        budget = extractBudget(from: userMessage)
        
        // Simulate AI thinking delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
            self.generateHardcodedCart(for: userMessage)
        }
    }
    
    func useSuggestion(_ suggestion: String) {
        inputText = suggestion
        submitQuery()
    }
    
    // MARK: - Hardcoded Cart Generator (replaced by Claude API in Step 3)
    
    private func generateHardcodedCart(for query: String) {
        let lowercased = query.lowercased()
        
        if lowercased.contains("300") || lowercased.contains("dinner") {
            budget = budget == 0 ? 300 : budget
            cartItems = [
                GroceryItem(name: "Rice (1kg)", quantity: "1 pack", price: 65, emoji: "🍚", category: .grain),
                GroceryItem(name: "Dal Toor", quantity: "500g", price: 55, emoji: "🫘", category: .protein),
                GroceryItem(name: "Onions", quantity: "500g", price: 25, emoji: "🧅", category: .vegetable),
                GroceryItem(name: "Tomatoes", quantity: "500g", price: 30, emoji: "🍅", category: .vegetable),
                GroceryItem(name: "Cooking Oil", quantity: "500ml", price: 75, emoji: "🫙", category: .grain),
                GroceryItem(name: "Bread", quantity: "1 loaf", price: 40, emoji: "🍞", category: .grain),
            ]
            messages.append(ChatMessage(
                text: "Here's a simple dinner plan for ₹\(Int(cartItems.reduce(0) { $0 + $1.price })). Rice + dal is the most filling option under ₹300.",
                isUser: false
            ))
            
        } else if lowercased.contains("500") || lowercased.contains("4 day") || lowercased.contains("four day") {
            budget = budget == 0 ? 500 : budget
            cartItems = [
                GroceryItem(name: "Rice (2kg)", quantity: "1 pack", price: 120, emoji: "🍚", category: .grain),
                GroceryItem(name: "Milk", quantity: "1L × 2", price: 60, emoji: "🥛", category: .dairy),
                GroceryItem(name: "Bread", quantity: "1 loaf", price: 40, emoji: "🍞", category: .grain),
                GroceryItem(name: "Bananas", quantity: "6 pcs", price: 30, emoji: "🍌", category: .fruit),
                GroceryItem(name: "Peanut Butter", quantity: "200g", price: 89, emoji: "🥜", category: .protein),
                GroceryItem(name: "Curd", quantity: "400g", price: 45, emoji: "🥣", category: .dairy),
                GroceryItem(name: "Mixed Vegetables", quantity: "500g", price: 55, emoji: "🥦", category: .vegetable),
            ]
            messages.append(ChatMessage(
                text: "Cart ready for 4 days! I picked items that last longer and cover breakfast, lunch, and dinner. Total ₹\(Int(cartItems.reduce(0) { $0 + $1.price })) — under your ₹500 budget.",
                isUser: false
            ))
            
        } else if lowercased.contains("breakfast") {
            budget = budget == 0 ? 200 : budget
            cartItems = [
                GroceryItem(name: "Oats", quantity: "500g", price: 79, emoji: "🥣", category: .grain),
                GroceryItem(name: "Eggs", quantity: "6 pcs", price: 54, emoji: "🥚", category: .protein),
                GroceryItem(name: "Banana", quantity: "6 pcs", price: 30, emoji: "🍌", category: .fruit),
                GroceryItem(name: "Milk", quantity: "500ml", price: 30, emoji: "🥛", category: .dairy),
            ]
            messages.append(ChatMessage(
                text: "These 4 items give you a healthy breakfast for 5–6 days. Eggs + oats = protein + carbs, perfect for hostel cooking.",
                isUser: false
            ))
            
        } else {
            budget = budget == 0 ? 800 : budget
            cartItems = [
                GroceryItem(name: "Rice (5kg)", quantity: "1 pack", price: 280, emoji: "🍚", category: .grain),
                GroceryItem(name: "Dal", quantity: "1kg", price: 110, emoji: "🫘", category: .protein),
                GroceryItem(name: "Milk", quantity: "1L × 3", price: 90, emoji: "🥛", category: .dairy),
                GroceryItem(name: "Vegetables Mix", quantity: "1kg", price: 80, emoji: "🥦", category: .vegetable),
                GroceryItem(name: "Cooking Oil", quantity: "1L", price: 140, emoji: "🫙", category: .grain),
                GroceryItem(name: "Bread", quantity: "2 loaves", price: 80, emoji: "🍞", category: .grain),
            ]
            messages.append(ChatMessage(
                text: "Here's a full week grocery plan. Total ₹\(Int(cartItems.reduce(0) { $0 + $1.price })) — covers all meals for 7 days.",
                isUser: false
            ))
        }
        
        isLoading = false
        showCart = true
    }
    
    private func extractBudget(from text: String) -> Double {
        let numbers = text.components(separatedBy: CharacterSet.decimalDigits.inverted)
            .filter { !$0.isEmpty }
            .compactMap { Double($0) }
            .filter { $0 >= 100 && $0 <= 5000 }
        return numbers.first ?? 0
    }
}
