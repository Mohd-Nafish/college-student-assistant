//
//  BudgetTrackerView.swift
//  college-student-assistant
//
//  Created by Mohd Nafishuddin on 28/06/26.
//

import SwiftUI

struct BudgetTrackerView: View {
    
    @State private var viewModel = BudgetViewModel()
    @State private var animateProgress = false
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    headerView
                    budgetCardView
                    aiAdviceCard
                    recentTransactionsView
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.0).delay(0.3)) {
                animateProgress = true
            }
        }
    }
    
    // MARK: - Header
    
    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("June 2026")
                    .font(.caption)
                    .foregroundStyle(.gray)
                Text("Food Budget")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
            }
            Spacer()
            Image(systemName: "indianrupeesign.circle.fill")
                .font(.system(size: 36))
                .foregroundStyle(.orange)
        }
        .padding(.top, 16)
    }
    
    // MARK: - Budget Card
    
    private var budgetCardView: some View {
        VStack(spacing: 20) {
            
            // Spent / Remaining row
            HStack {
                budgetStat(
                    label: "Spent",
                    value: "₹\(Int(viewModel.amountSpent))",
                    color: .orange
                )
                Spacer()
                budgetStat(
                    label: "Remaining",
                    value: "₹\(Int(viewModel.remaining))",
                    color: viewModel.remaining < 500 ? .red : .green,
                    alignment: .trailing
                )
            }
            
            // Progress Bar
            VStack(alignment: .leading, spacing: 8) {
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.white.opacity(0.08))
                            .frame(height: 12)
                        
                        RoundedRectangle(cornerRadius: 6)
                            .fill(progressGradient)
                            .frame(
                                width: animateProgress
                                    ? geo.size.width * viewModel.spentPercentage
                                    : 0,
                                height: 12
                            )
                    }
                }
                .frame(height: 12)
                
                HStack {
                    Text("\(Int(viewModel.spentPercentage * 100))% used")
                        .font(.caption)
                        .foregroundStyle(.gray)
                    Spacer()
                    Text("₹\(Int(viewModel.monthlyBudget)) total")
                        .font(.caption)
                        .foregroundStyle(.gray)
                }
            }
            
            Divider()
                .background(Color.white.opacity(0.1))
            
            // Stats row
            HStack {
                miniStat(label: "Avg/day", value: "₹\(Int(viewModel.averagePerDay))")
                Spacer()
                miniStat(label: "Days left", value: "\(viewModel.daysLeftInMonth)", alignment: .center)
                Spacer()
                miniStat(label: "Ideal/day", value: "₹\(Int(viewModel.monthlyBudget / 30))", alignment: .trailing)
            }
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.08), lineWidth: 1)
                )
        )
    }
    
    // MARK: - AI Advice Card
    
    private var aiAdviceCard: some View {
        HStack(alignment: .top, spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color.orange.opacity(0.15))
                    .frame(width: 36, height: 36)
                Text("✦")
                    .font(.system(size: 16))
                    .foregroundStyle(.orange)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text("AI Advice")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(.orange)
                    .textCase(.uppercase)
                    .tracking(1)
                
                Text(viewModel.aiAdvice)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)
            }
            
            Spacer()
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.orange.opacity(0.08))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.orange.opacity(0.2), lineWidth: 1)
                )
        )
    }
    
    // MARK: - Recent Transactions
    
    private var recentTransactionsView: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Recent")
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.gray)
                .textCase(.uppercase)
                .tracking(1)
            
            VStack(spacing: 2) {
                ForEach(viewModel.recentTransactions) { transaction in
                    transactionRow(transaction)
                }
            }
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.white.opacity(0.04))
            )
        }
    }
    
    private func transactionRow(_ transaction: Transaction) -> some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(transaction.type.color.opacity(0.12))
                    .frame(width: 36, height: 36)
                Image(systemName: transaction.type.icon)
                    .font(.system(size: 14))
                    .foregroundStyle(transaction.type.color)
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text(transaction.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundStyle(.white)
                Text(transaction.subtitle)
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
            
            Spacer()
            
            Text("−₹\(Int(transaction.amount))")
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.white.opacity(0.8))
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
    }
    
    // MARK: - Helpers
    
    private var progressGradient: LinearGradient {
        let percentage = viewModel.spentPercentage
        let color: Color = percentage > 0.85 ? .red : percentage > 0.65 ? .orange : .green
        return LinearGradient(
            colors: [color.opacity(0.7), color],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
    
    private func budgetStat(label: String, value: String, color: Color, alignment: HorizontalAlignment = .leading) -> some View {
        VStack(alignment: alignment, spacing: 4) {
            Text(label)
                .font(.caption)
                .foregroundStyle(.gray)
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(color)
        }
    }
    
    private func miniStat(label: String, value: String, alignment: HorizontalAlignment = .leading) -> some View {
        VStack(alignment: alignment, spacing: 4) {
            Text(label)
                .font(.caption2)
                .foregroundStyle(.gray)
            Text(value)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.white)
        }
    }
}

#Preview {
    BudgetTrackerView()
}
