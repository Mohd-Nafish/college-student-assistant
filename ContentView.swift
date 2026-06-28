//
//  ContentView.swift
//  college-student-assistant
//
//  Created by Mohd Nafishuddin on 28/06/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            GroceryPlanningView()
                .tabItem {
                    Label("Groceries", systemImage: "cart.fill")
                }
            
            BudgetTrackerView()
                .tabItem {
                    Label("Budget", systemImage: "indianrupeesign.circle.fill")
                }
        }
        .tint(.green)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
