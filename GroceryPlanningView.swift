//
//  GroceryPlanningView.swift
//  college-student-assistant
//
//  Created by Mohd Nafishuddin on 28/06/26.
//

import SwiftUI

struct GroceryPlanningView: View {
    
    @State private var viewModel = GroceryPlanningViewModel()
    @FocusState private var isInputFocused: Bool
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 0) {
                headerView
                
                ScrollViewReader { proxy in
                    ScrollView {
                        VStack(spacing: 16) {
                            if viewModel.messages.isEmpty {
                                emptyStateView
                            } else {
                                messagesView
                            }
                            
                            if viewModel.isLoading {
                                loadingView
                                    .id("loading")
                            }
                            
                            if viewModel.showCart && !viewModel.cartItems.isEmpty {
                                cartView
                                    .id("cart")
                                    .transition(.move(edge: .bottom).combined(with: .opacity))
                            }
                            
                            Color.clear.frame(height: 8).id("bottom")
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 16)
                        .animation(.easeOut(duration: 0.4), value: viewModel.showCart)
                        .animation(.easeOut(duration: 0.3), value: viewModel.isLoading)
                    }
                    .onChange(of: viewModel.showCart) { _, _ in
                        withAnimation {
                            proxy.scrollTo("bottom", anchor: .bottom)
                        }
                    }
                    .onChange(of: viewModel.isLoading) { _, _ in
                        withAnimation {
                            proxy.scrollTo("bottom", anchor: .bottom)
                        }
                    }
                }
                
                inputBarView
            }
        }
        .onTapGesture {
            isInputFocused = false
        }
    }
    
    // MARK: - Header
    
    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Grocery Planner")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                Text("Tell me your budget & days")
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
            Spacer()
            Image(systemName: "cart.fill")
                .font(.system(size: 28))
                .foregroundStyle(.green)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(Color.black)
    }
    
    // MARK: - Empty State
    
    private var emptyStateView: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 40)
            
            VStack(spacing: 8) {
                Text("🛒")
                    .font(.system(size: 52))
                Text("What do you need?")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                Text("Tell me your budget and I'll\nbuild your Instamart cart.")
                    .font(.subheadline)
                    .foregroundStyle(.gray)
                    .multilineTextAlignment(.center)
                    .lineSpacing(3)
            }
            
            // Suggestion chips
            VStack(spacing: 10) {
                ForEach(viewModel.suggestions, id: \.self) { suggestion in
                    Button {
                        viewModel.useSuggestion(suggestion)
                    } label: {
                        HStack {
                            Text(suggestion)
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.85))
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.white.opacity(0.05))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.white.opacity(0.08), lineWidth: 1)
                                )
                        )
                    }
                }
            }
            
            Spacer(minLength: 20)
        }
    }
    
    // MARK: - Messages
    
    private var messagesView: some View {
        VStack(spacing: 12) {
            ForEach(viewModel.messages) { message in
                HStack {
                    if message.isUser { Spacer(minLength: 48) }
                    
                    Text(message.text)
                        .font(.subheadline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(message.isUser
                                    ? Color.green.opacity(0.2)
                                    : Color.white.opacity(0.07))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(
                                            message.isUser
                                                ? Color.green.opacity(0.3)
                                                : Color.white.opacity(0.1),
                                            lineWidth: 1
                                        )
                                )
                        )
                    
                    if !message.isUser { Spacer(minLength: 48) }
                }
            }
        }
    }
    
    // MARK: - Loading
    
    private var loadingView: some View {
        HStack(spacing: 6) {
            ForEach(0..<3, id: \.self) { i in
                Circle()
                    .fill(Color.green.opacity(0.6))
                    .frame(width: 7, height: 7)
                    .scaleEffect(viewModel.isLoading ? 1.0 : 0.5)
                    .animation(
                        .easeInOut(duration: 0.5)
                        .repeatForever()
                        .delay(Double(i) * 0.15),
                        value: viewModel.isLoading
                    )
            }
            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white.opacity(0.05))
        )
    }
    
    // MARK: - Cart View
    
    private var cartView: some View {
        VStack(alignment: .leading, spacing: 0) {
            
            // Cart header
            HStack {
                Image(systemName: "cart.fill")
                    .foregroundStyle(.green)
                Text("Instamart Cart")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                Spacer()
                Text("\(viewModel.cartItems.count) items")
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            
            Divider().background(Color.white.opacity(0.08))
            
            // Cart items
            VStack(spacing: 0) {
                ForEach(Array(viewModel.cartItems.enumerated()), id: \.element.id) { index, item in
                    cartItemRow(item: item)
                    if index < viewModel.cartItems.count - 1 {
                        Divider()
                            .background(Color.white.opacity(0.05))
                            .padding(.leading, 56)
                    }
                }
            }
            
            Divider().background(Color.white.opacity(0.08))
            
            // Total row
            VStack(spacing: 12) {
                HStack {
                    Text("Total")
                        .font(.subheadline)
                        .foregroundStyle(.gray)
                    Spacer()
                    Text("₹\(Int(viewModel.cartTotal))")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                }
                
                if viewModel.cartSavings > 0 {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                            .font(.caption)
                        Text("₹\(Int(viewModel.cartSavings)) under your budget")
                            .font(.caption)
                            .foregroundStyle(.green)
                        Spacer()
                    }
                }
                
                // Order button
                Button {
                    // Instamart checkout — Swiggy MCP in Step 4
                } label: {
                    HStack {
                        Image(systemName: "bag.fill")
                        Text("Order on Instamart")
                            .fontWeight(.semibold)
                    }
                    .font(.subheadline)
                    .foregroundStyle(.black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.green)
                    )
                }
            }
            .padding(16)
        }
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.08), lineWidth: 1)
                )
        )
    }
    
    private func cartItemRow(item: GroceryItem) -> some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(item.category.color.opacity(0.12))
                    .frame(width: 36, height: 36)
                Text(item.emoji)
                    .font(.system(size: 18))
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text(item.name)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundStyle(.white)
                Text(item.quantity)
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
            
            Spacer()
            
            Text("₹\(Int(item.price))")
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.white.opacity(0.85))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 11)
    }
    
    // MARK: - Input Bar
    
    private var inputBarView: some View {
        VStack(spacing: 0) {
            Divider().background(Color.white.opacity(0.08))
            
            HStack(spacing: 12) {
                TextField("e.g. ₹500 groceries for 4 days", text: $viewModel.inputText)
                    .font(.subheadline)
                    .foregroundStyle(.white)
                    .tint(.green)
                    .focused($isInputFocused)
                    .submitLabel(.send)
                    .onSubmit {
                        viewModel.submitQuery()
                    }
                
                Button {
                    viewModel.submitQuery()
                } label: {
                    Image(systemName: viewModel.isLoading ? "ellipsis" : "arrow.up.circle.fill")
                        .font(.system(size: 30))
                        .foregroundStyle(viewModel.inputText.isEmpty ? .gray : .green)
                }
                .disabled(viewModel.inputText.isEmpty || viewModel.isLoading)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.black)
        }
    }
}

#Preview {
    GroceryPlanningView()
}
