# 🍱 College Student Assistant

> **"I have ₹300. What can I eat tonight?"**
> Today's apps show you restaurants. This app answers your actual question.

An iOS app built for college students in India who manage tight food budgets. Powered by Swiggy's Food and Instamart MCP servers + AI, it helps you plan meals, build grocery carts, and track spending — all through natural language.

---

## The Problem

Every college student asks themselves the same questions:

- *"I only have ₹300 left this week."*
- *"What can I eat tonight?"*
- *"I need groceries that last until Friday."*
- *"What's the cheapest healthy meal nearby?"*
- *"Should I order food or cook?"*

Existing food apps don't answer these questions. They just show you restaurants.

---

## Features

### 🛒 AI Grocery Planning
Tell the app your budget and how many days you need to cover. It builds a real Instamart cart with items that fit.

```
"I have ₹500. Need groceries for four days."
```
→ AI suggests: Rice, Milk, Bread, Bananas, Peanut Butter, Curd, Vegetables — **Total: ₹487**

### 🍽️ Smart Meal Finder
Ask in plain language. Get real restaurant results filtered by your budget.

```
"What can I eat near me under ₹150?"
```
→ Surfaces nearby options from Swiggy Food with live pricing.

### 📊 Monthly Budget Tracker
Set a monthly food budget. The app tracks daily spending and warns you before you run out.

```
Monthly Budget: ₹6,000
Spent: ████████░░ 78%
Remaining: ₹1,320

AI: "At this pace, your budget runs out 5 days early.
     Reduce food delivery by ₹80/day."
```

### ⚖️ Order vs Cook Decider
The app compares ordering from Swiggy vs buying ingredients from Instamart and tells you which makes more sense for your budget right now.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Platform | iOS 18+, Swift 6 |
| UI | SwiftUI + MVVM |
| Concurrency | Swift Concurrency (async/await, strict mode) |
| Networking | URLSession + Streamable HTTP (MCP) |
| Auth | OAuth 2.1 with PKCE via ASWebAuthenticationSession |
| AI | Claude API (natural language → MCP tool calls) |
| Local Storage | SwiftData |
| Grocery & Food | Swiggy Instamart MCP + Swiggy Food MCP |

---

## Swiggy MCP Integration

This app uses two of Swiggy's MCP servers:

- **Swiggy Instamart** — grocery discovery, cart building, SKU search across 50k+ products
- **Swiggy Food** — restaurant discovery, menu browsing, price filtering

Natural language queries from the user are interpreted by Claude API and mapped to the appropriate MCP tool calls. For example:

- *"₹300, dinner tonight"* → `food/search` with location + price filter
- *"Groceries for 4 days under ₹500"* → `instamart/search` + cart build

Built as part of the [Swiggy Builders Club](https://mcp.swiggy.com/builders/) program.

---

## Project Status

| Milestone | Status |
|---|---|
| Repo setup & architecture | ✅ Done |
| SwiftUI app scaffolding | ✅ Done |
| Swiggy MCP integration (local) | 🔧 In progress |
| Budget tracker UI | 🔧 In progress |
| AI grocery planning flow | 🔧 In progress |
| Demo video | ⏳ Coming soon |
| Production MCP credentials | ⏳ Pending Swiggy review |

---

## Author

**Mohd Nafish** — iOS Developer  
B.Tech Computer Science, Presidency University Bengaluru (2026)  
[GitHub](https://github.com/Mohd-Nafish) · [LinkedIn](https://linkedin.com/in/your-handle)

---

*Built for the Swiggy Builders Club — Developer Track*
